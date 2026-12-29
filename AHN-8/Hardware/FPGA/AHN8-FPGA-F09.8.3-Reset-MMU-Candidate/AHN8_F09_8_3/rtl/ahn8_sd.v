// F07.4.0. SDHC INIT and single-sector READ / gated WRITE.
module ahn8_sd(
 input wire clk,rst,
 input wire [9:0] addr,input wire [7:0] wdata,input wire write_commit,
 output reg [7:0] rdata,output wire initialized,
 input wire sd_miso, output wire sd_sclk,sd_mosi,output reg sd_cs_n=1,
 output wire sd_activity,sd_irq,output reg sd_ready=0
);
 localparam [3:0] IDLE=0,PREAMBLE=1,COMMAND=2,RESPONSE=3,TRAILER=4,REJECT=5,
                  EXTENDED=6,TOKEN=7,CSD=8,CRC_HI=9,CRC_LO=10,BLOCK_DATA=11,
                  WRITE_GAP=12,WRITE_REPLY=13,PROGRAM_BUSY=14,STATUS2=15;
 localparam [3:0] CMD0=0,CMD8=1,CMD55=2,ACMD41=3,CMD58=4,CMD9=5,CMD17=6,
                  CMD59=7,CMD24=8,CMD13=9;
 localparam [2:0] NOT_INIT=2,UNSUPPORTED=3,RANGE=4,PROTECTED=5,TIMEOUT=6,IO_ERROR=7;
 reg [3:0] state=IDLE;
 reg [3:0] phase;
 reg card_protected;
 reg retry_pair;
 reg [14:0] wait_count;
 // Only C_SIZE[15:0] fits the 32 GiB Studio limit. Keep the carry!
 reg [16:0] units;
 wire [31:0] capacity=sd_ready ? {5'b0,units,10'b0} : 32'd0;
 wire busy=(state!=IDLE);
 reg [3:0] index;
 reg [1:0] control;
 reg [31:0] lba;
 // Compare in groups of 1024 sectors. LBA writes are locked while busy.
 wire out_of_range=(|lba[31:27]) || (lba[26:10]>=units);
 wire reading=(phase==CMD17);
 wire writing=(phase==CMD24);
 wire sector_command=reading || writing;
 wire last_command=(phase==CMD9 || reading || phase==CMD13);
 reg [2:0] error,pending_error;
 reg done,failed;
 wire buffer_sel=addr[9]; // F600..F7FF, F500 has bit 9 clear
 wire reg_write=write_commit&&!buffer_sel;
 // Studio IRQ6 is a level. The existing sticky flags are the only
 // pending storage. Clearing just DONE on a failure leaves FAILED set.
 assign sd_irq=control[0] && (done || failed);
 assign sd_activity=busy && state!=REJECT;

 wire spi_active,spi_done,sampled,sample_bit;
 wire start=sd_activity&&!spi_active&&!spi_done;
 wire [7:0] rx;
 // A single 1 KiB RAM exposes one 512-byte bank. A successful CMD17
 // replaces every byte in the hidden bank before a swap. The reset
 // scrub counter wraps to zero and also supplies the transfer offset.
 (* ram_style="block" *) reg [7:0] sector [0:1023];
 reg [8:0] offset=0;
 reg clearing=1,visible=0;
 reg [7:0] buf_q;
 // During WRITE, lock the CPU out and prefetch the visible bank.
 // TOKEN fetches byte zero. Each SPI launch advances the RAM address
 // while the shifter holds the previous byte. Offset wraps after byte 511.
 wire incoming=(state==BLOCK_DATA && reading);
 wire outgoing=(state==BLOCK_DATA && writing);
 wire use_offset=clearing || incoming || outgoing || (writing && state==TOKEN);
 wire [9:0] buf_addr={visible ^ incoming,use_offset ? offset : addr[8:0]};
 wire buf_we=clearing || (incoming && spi_done) || (write_commit && buffer_sel && !busy);
 wire [7:0] buf_data=clearing ? 8'd0 : incoming ? rx : wdata;
 assign initialized=!clearing;
 always @(posedge clk)begin
  if(rst)begin clearing<=1;offset<=0;visible<=0;end
  else begin
   if(clearing || (incoming && spi_done) || (outgoing && start))begin
    offset<=offset+1'b1;
    if(&offset)clearing<=0;
   end
   if(state==TRAILER && spi_done && reading && pending_error==0)
    visible<=~visible;
  end
  if(buf_we)sector[buf_addr]<=buf_data;
  else buf_q<=sector[buf_addr];
 end

 always @* begin
  rdata=8'hff;
  if(buffer_sel)begin
   if(!busy&&!clearing)rdata=buf_q;
  end else if(addr[7:4]==0)begin
   case(addr[3:0])
    4'h1:rdata={4'b0,failed,done,sd_ready,busy};
    4'h2:rdata={6'b0,control};
    4'h3:rdata={5'b0,error};
    4'h4:rdata=lba[7:0];
    4'h5:rdata=lba[15:8];
    4'h6:rdata=lba[23:16];
    4'h7:rdata=lba[31:24];
    4'h8:rdata=capacity[7:0];
    4'h9:rdata=capacity[15:8];
    4'ha:rdata=capacity[23:16];
    4'hb:rdata=capacity[31:24];
    default:rdata=8'hff;
   endcase
  end
 end

 reg [7:0] tx,opcode;
 reg [15:0] crc;
 // CRC7 on the first 40 outgoing bits of each command, including the
 // variable LBA. MOSI remains stable until the following falling edge.
 reg [6:0] cmd_crc;
 always @(posedge clk)begin
  if(state!=COMMAND)cmd_crc<=0;
  else if(sampled && index!=5)
   cmd_crc<={cmd_crc[5:0],1'b0} ^ ((cmd_crc[6]^sd_mosi) ? 7'h09 : 7'h00);
 end
 always @* begin
  case(phase)
   CMD0:   opcode=8'h40;
   CMD8:   opcode=8'h48;
   CMD55:  opcode=8'h77;
   ACMD41: opcode=8'h69;
   CMD58:  opcode=8'h7a;
   CMD9:   opcode=8'h49;
   CMD17:  opcode=8'h51;
   CMD59:  opcode=8'h7b;
   CMD24:  opcode=8'h58;
   default:opcode=8'h4d;
  endcase
  tx=8'hff;
  if(state==COMMAND)begin
   case(index)
    0:tx=opcode;
    1:tx=sector_command ? lba[31:24] : ((phase==ACMD41) ? 8'h40 : 8'd0);
    2:tx=sector_command ? lba[23:16] : 8'd0;
    3:tx=sector_command ? lba[15:8] : ((phase==CMD8) ? 8'h01 : 8'd0);
    4:tx=sector_command ? lba[7:0] : ((phase==CMD8) ? 8'haa : {7'b0,phase==CMD59});
    5:tx={cmd_crc,1'b1};
    default:tx=0;
   endcase
  end else if(writing)begin
   case(state)
    TOKEN:tx=8'hfe;
    BLOCK_DATA:tx=buf_q;
    CRC_HI:tx=crc[15:8];
    CRC_LO:tx=crc[7:0];
    default:tx=8'hff;
   endcase
  end
 end
 ahn8_sd_spi spi(.clk(clk),.rst(rst),.start(start),.tx(tx),.rx(rx),
   .active(spi_active),.done(spi_done),.sclk(sd_sclk),.mosi(sd_mosi),.miso(sd_miso),
   .sampled(sampled),.sample_bit(sample_bit));

 // One CRC16 engine covers incoming CSD/data and outgoing data.
 // The registered sample pulse occurs while MOSI is still stable.
 wire crc_bit=writing ? sd_mosi : sample_bit;
 always @(posedge clk)begin
  if(state==TOKEN)crc<=0;
  else if((state==CSD || state==BLOCK_DATA) && sampled)
   crc<={crc[14:0],1'b0} ^ ((crc[15]^crc_bit) ? 16'h1021 : 16'h0000);
 end

 always @(posedge clk)begin
  if(rst)begin
   state<=IDLE;sd_cs_n<=1;sd_ready<=0;index<=0;phase<=CMD0;
   lba<=0;control<=0;card_protected<=0;done<=0;failed<=0;error<=0;pending_error<=0;
  end else begin
   if(reg_write)begin
    case(addr[7:0])
     8'h00:if(!busy&&!clearing)begin
      done<=0;failed<=0;error<=0;index<=0;
      if(wdata==1)begin
       sd_ready<=0;state<=PREAMBLE;phase<=CMD0;pending_error<=0;
       wait_count<=15'd4095;
      end else if((wdata==2 || wdata==3) && sd_ready)begin
       if(out_of_range)begin pending_error<=RANGE;state<=REJECT;end
       else if(wdata==3 && (!control[1] || card_protected))begin
        pending_error<=PROTECTED;state<=REJECT;
       end else begin
        // Permission is sampled at acceptance. Later control writes
        // affect only subsequent commands. CRC must be enabled first.
        phase<=(wdata==3) ? CMD59 : CMD17;
        pending_error<=0;sd_cs_n<=0;state<=COMMAND;
       end
      end else begin
       // Local rejection must not change a previously validated capacity.
       pending_error<=(!sd_ready && (wdata==2||wdata==3)) ? NOT_INIT : UNSUPPORTED;
       state<=REJECT;
      end
     end
     8'h01:begin
      if(wdata[2])done<=0;
      if(wdata[3])failed<=0;
     end
     8'h02:control<=wdata[1:0];
     8'h04:if(!busy)lba[7:0]<=wdata;
     8'h05:if(!busy)lba[15:8]<=wdata;
     8'h06:if(!busy)lba[23:16]<=wdata;
     8'h07:if(!busy)lba[31:24]<=wdata;
     default:begin end
    endcase
   end
   // Byte completion inhibits restart for one cycle. CS changes only
   // between bytes, with SCLK low. Each TRAILER clocks eight ones.
   if(spi_done)begin
    index<=index+1'b1;
    case(state)
     PREAMBLE:if(index==9)begin index<=0;sd_cs_n<=0;state<=COMMAND;end
     COMMAND:if(index==5)begin index<=0;state<=RESPONSE;end
     RESPONSE:begin
      if(!rx[7])begin
       retry_pair<=0;index<=0;
       if(phase==CMD13)begin
        if(rx!=0)pending_error<=IO_ERROR;
        state<=STATUS2;
       end else if((phase==CMD0 || phase==CMD8) ? (rx!=1) :
          (phase==CMD55 || phase==ACMD41) ? (rx>1) : (rx!=0))begin
        pending_error<=(rx[2] && phase!=CMD0) ? UNSUPPORTED : IO_ERROR;
        sd_cs_n<=1;state<=TRAILER;
       end else if(phase==CMD8 || phase==CMD58)state<=EXTENDED;
       else if(writing)begin
        state<=WRITE_GAP;wait_count<=15'd8191;
       end else if(phase==CMD59)begin
        state<=TRAILER;sd_cs_n<=1;
       end else if(last_command)begin
        state<=TOKEN;wait_count<=15'd8191;
       end else begin
        sd_cs_n<=1;state<=TRAILER;
        if(phase==ACMD41 && rx[0])begin
         // 4096 pairs at >=16 bytes per pair allow at least 1.36 s.
         if(wait_count==0)pending_error<=TIMEOUT;
         wait_count<=wait_count-1'b1;
         retry_pair<=1;
        end
       end
      end else if(&index)begin
       pending_error<=TIMEOUT;sd_cs_n<=1;state<=TRAILER;
      end
     end
     EXTENDED:begin
      // R7 echoes VHS=1 and AA. OCR must report power-up, CCS and
      // a supported supply range including the board's 3.3 V rail.
      if(phase==CMD8)begin
       if(index==2 && rx[3:0]!=1)pending_error<=UNSUPPORTED;
       if(index==3 && rx!=8'haa)pending_error<=IO_ERROR;
      end else begin
       if(index==0 && rx[7:6]!=2'b11)pending_error<=UNSUPPORTED;
       if(index==1 && rx[5:4]==0)pending_error<=UNSUPPORTED;
      end
      if(index==3)begin
       sd_cs_n<=1;state<=TRAILER;
      end
     end
     // At least one FF byte separates the CMD24 response and FE.
     WRITE_GAP:begin
      if(rx==8'hff)state<=TOKEN;
      else if(wait_count==0)begin
       pending_error<=TIMEOUT;sd_cs_n<=1;state<=TRAILER;
      end else wait_count<=wait_count-1'b1;
     end
     TOKEN:begin
      if(writing)state<=BLOCK_DATA;
      else if(rx==8'hfe)begin index<=0;state<=reading ? BLOCK_DATA : CSD;end
      else if(rx!=8'hff || wait_count==0)begin
       pending_error<=(rx==8'hff) ? TIMEOUT : IO_ERROR;
       sd_cs_n<=1;state<=TRAILER;
      end else wait_count<=wait_count-1'b1;
     end
     CSD:begin
      // MSB first. CSD v2, READ_BL_LEN=9, C_SIZE[69:48], end bit.
      case(index)
       0:if(rx[7:6]!=2'b01)pending_error<=UNSUPPORTED;
       5:if(rx[3:0]!=9)pending_error<=UNSUPPORTED;
       7:if(|rx[5:0])pending_error<=UNSUPPORTED;
       8:units[16:8]<={1'b0,rx};
       9:units[7:0]<=rx;
       14:card_protected<=|rx[5:4];
       15:begin
        if(!rx[0])pending_error<=IO_ERROR;
        else if(units<17'h01000)pending_error<=UNSUPPORTED;
        units<=units+1'b1;
        state<=CRC_HI;
       end
       default:begin end
      endcase
     end
     BLOCK_DATA:if(writing ? (offset==0) : (&offset))state<=CRC_HI;
     CRC_HI:begin
      if(!writing && rx!=crc[15:8])pending_error<=IO_ERROR;
      state<=CRC_LO;
     end
     CRC_LO:begin
      if(writing)begin index<=0;state<=WRITE_REPLY;end
      else begin
       if(rx!=crc[7:0])pending_error<=IO_ERROR;
       sd_cs_n<=1;state<=TRAILER;
      end
     end
     WRITE_REPLY:begin
      // Only xxx00101 means accepted. Drain busy even on a rejection.
      if(rx!=8'hff)begin
       if(rx[4:0]!=5'h05)pending_error<=IO_ERROR;
       wait_count<=15'd32767;state<=PROGRAM_BUSY;
      end else if(&index)begin
       pending_error<=TIMEOUT;sd_cs_n<=1;state<=TRAILER;
      end
     end
     PROGRAM_BUSY:begin
      // Allow 32768 poll bytes (about 682 ms). No automatic retry.
      if(rx==8'hff)begin sd_cs_n<=1;state<=TRAILER;end
      else if(wait_count==0)begin
       pending_error<=TIMEOUT;sd_cs_n<=1;state<=TRAILER;
      end else wait_count<=wait_count-1'b1;
     end
     STATUS2:begin
      // CMD13 R2 second byte. Detect locked media and WP violations.
      if(rx!=0 && pending_error==0)
       pending_error<=(rx!=8'hff && (rx[5] || rx[0])) ? PROTECTED : IO_ERROR;
      sd_cs_n<=1;state<=TRAILER;
     end
     TRAILER:if(pending_error==0 && !last_command)begin
      phase<=retry_pair ? CMD55 : phase+1'b1;
      index<=0;sd_cs_n<=0;state<=COMMAND;
     end
     default:begin end
    endcase
   end
   // Completion wins over simultaneous W1C. Publish only after bus release.
   if(state==REJECT || (state==TRAILER && spi_done && (pending_error!=0 || last_command)))begin
    state<=IDLE;error<=pending_error;done<=1;failed<=(pending_error!=0);
    // A timeout invalidates the session. Other sector errors keep
    // the initialized capacity. Never replay a possibly committed write.
    if(state==TRAILER && (phase<=CMD9 || pending_error==TIMEOUT))
     sd_ready<=(pending_error==0);
   end
  end
 end
endmodule
