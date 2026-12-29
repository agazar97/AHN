// F09.4.0: half duplex BL702 UART monitor at 27 MHz / 115200 baud.
// One outstanding request. STEP uses a separate monotonic token (mod 256).
// Shared RX/TX bit timer, byte shifter, serial CRC and existing ms tick; no packet RAM.
module ahn8_debug_uart(
 input wire clk, rst, rx, ms_tick,
 output reg tx,
 input wire [6:0] live_status, // bit 6 = core boundary halt confirmed
 output reg halt_request,
 input wire step_ready, input wire [1:0] step_result,
 output reg step_start,
 input wire [63:0] registers, input wire [15:0] pc,sp, input wire [4:0] flags,
 input wire mem_allowed,mem_ready,mem_rsp_valid,mem_error, input wire [7:0] mem_rdata,
 output wire mem_valid, output wire [22:0] mem_addr
);
 localparam [7:0] BIT_LAST=233, HALF_LAST=116;
 localparam [6:0] GAP_LAST=7'd100; // 101 ticks give 100..101 ms
 (* ASYNC_REG="TRUE" *) reg rx_meta,rx_sync;
 reg [7:0] divider,shift;
 reg [3:0] bit_phase;
 reg [4:0] pos;
 reg [6:0] age;
 reg [7:0] command,sequence_id;
 reg [7:0] status_snapshot;
 reg reply;
 reg [15:0] crc;
 wire info=command==8'h01;
 wire status=command==8'h0B;
 wire control=command[7:1]==7'h01; // 02 HALT, 03 RESUME
 wire step=command==8'h04;
 wire step_info=command==8'h0C;
 wire regs=command==8'h0D;
 wire mem_read=command==8'h0E;
 localparam [1:0] M_IDLE=0,M_REQUEST=1,M_WAIT=2;
 reg [1:0] mem_state;
 reg [23:0] mem_address;
 assign mem_addr=mem_address[22:0];
 assign mem_valid=mem_state==M_REQUEST&&mem_allowed;
 reg [1:0] control_error,step_result_snapshot;
 wire mem_ok=mem_read&&control_error==0;
 // No register snapshot RAM: the CPU is held for the complete reply.
 // If lock/reset/fault interrupts the halt, the trailing validity byte clears.
 reg regs_valid;

 wire regs_ok=regs&&control_error==0;
 wire [7:0] rf_byte=registers[{pos[2:0],3'b0}+:8];
 reg [7:0] last_step_token;
 reg step_seen;
 wire [7:0] next_step_token=last_step_token+8'd1;
 wire step_duplicate=step_seen&&sequence_id==last_step_token;
 wire [4:0] payload_len=regs_ok?5'd15:info?5'd10:step_info?5'd3:(status||mem_ok)?5'd2:5'd1;
 reg [7:0] outbyte;
 always @* begin
  case(pos)
   0:outbyte=8'h55;
   1:outbyte=8'haa;
   2:outbyte=8'h01;
   3:outbyte=command|8'h80;
   4:outbyte=sequence_id;
   5:outbyte={3'b0,payload_len};
   6:outbyte=0;
   7:outbyte=(step||control||regs||mem_read)?(control_error==0?8'd0:control_error==1?8'd7:control_error==2?8'd8:8'd9):
             (info||status||step_info)?8'd0:8'd6;
   8:outbyte=info?8'h41:status_snapshot;
   9:outbyte=step_info?{6'b0,step_result_snapshot}:8'h48;
   10:outbyte=8'h4e;
   11:outbyte=8'h38;
   12:outbyte=8'd9;
   13:outbyte=4;
   14:outbyte=0; // build F09.4.0
   15:outbyte=8'h3f; // INFO, STATUS, HALT/RESUME, STEP, READ_REGS, READ_MEM
   16:outbyte=regs?pc[7:0]:8'd128;
   17:outbyte=pc[15:8];
   18:outbyte=sp[7:0];
   19:outbyte=sp[15:8];
   20:outbyte={1'b0,live_status[5:4],flags};
   21:outbyte={7'b0,regs_valid&&live_status[6]};
   22:outbyte=crc[7:0];
   23:outbyte=crc[15:8];
   default:outbyte=0;
  endcase
  if(regs&&pos[4:3]==2'b01)outbyte=rf_byte;
 end
 // One common byte engine: the packet logic only sees byte boundaries.
 wire start_rx=!reply&&mem_state==M_IDLE&&bit_phase==0&&!rx_sync;
 wire start_tx=reply&&bit_phase==0;
 wire active=bit_phase!=0&&bit_phase!=11;
 wire advance=active&&divider==0;
 wire rx_stop=!reply&&advance&&bit_phase==10;
 wire tx_done=reply&&advance&&bit_phase==10;
 wire shift_data=advance&&(reply?(bit_phase<=8):(bit_phase>=2&&bit_phase<=9));
 always @(posedge clk)begin
  rx_meta<=rx;rx_sync<=rx_meta;
  if(rst)begin rx_meta<=1;rx_sync<=1;tx<=1;divider<=0;bit_phase<=0;end
  else begin
   if(start_rx)divider<=HALF_LAST;
   else if(start_tx||advance)divider<=BIT_LAST;
   else if(active)divider<=divider-1'b1;
   if(start_rx||start_tx)bit_phase<=1;
   else if(bit_phase==11)begin if(rx_sync)bit_phase<=0;end
   else if(advance)begin
    if(bit_phase==10)bit_phase<=(!reply&&!rx_sync)?4'd11:4'd0;
    else if(!reply&&bit_phase==1&&rx_sync)bit_phase<=0;
    else bit_phase<=bit_phase+1'b1;
   end
   if(start_tx)tx<=0;
   else if(reply&&advance&&bit_phase<=8)tx<=shift[0];
   else if(!reply||(advance&&bit_phase==9))tx<=1;
  end
  // The byte shifter is loaded before every TX byte and receives all eight
  // data bits before the parser reads it. It has no reset dependency.
  if(start_tx)shift<=outbyte;
  else if(shift_data)shift<={rx_sync&&!reply,shift[7:1]};
 end
 // The shifter stays stable for at least 116 clocks between byte events.
 // Process a CRC byte over eight clocks; this avoids the wide RX/TX CRC
 // source mux and unrolled XOR network. The CRC seed precedes the body.
 reg [3:0] crc_bits;
 wire good_stop=rx_stop&&rx_sync;
 wire seed=(good_stop&&pos==1&&shift==8'haa)||
           (good_stop&&pos==11&&shift==crc[15:8]&&!command[7]);
 wire feed=(start_tx&&pos>=2&&pos<=21)||
           (good_stop&&((pos==2&&shift==1)||pos==3||pos==4||
                       (pos>=5&&pos<=9)));
 wire feedback=crc[15]^shift[crc_bits[2:0]-3'd1];
 always @(posedge clk)begin
  if(rst||seed)begin crc<=16'hffff;crc_bits<=0;end
  else if(feed)crc_bits<=8;
  else if(crc_bits!=0)begin
   crc<={crc[14:0],1'b0}^(feedback?16'h1021:16'h0000);
   crc_bits<=crc_bits-1'b1;
  end
 end
 wire gap_tick=ms_tick&&(mem_state==M_REQUEST||(!reply&&mem_state==M_IDLE&&bit_phase==0&&rx_sync&&pos!=0));
 wire gap_expired=gap_tick&&age==GAP_LAST;
 always @(posedge clk)begin
  if(rst)begin
   pos<=0;age<=0;command<=0;sequence_id<=0;status_snapshot<=0;
   reply<=0;halt_request<=0;step_start<=0;last_step_token<=8'hff;step_seen<=0;
   control_error<=0;step_result_snapshot<=0;regs_valid<=0;mem_state<=M_IDLE;mem_address<=0;
  end else begin
   step_start<=0;
   if(reply&&regs&&!live_status[6])regs_valid<=0;
   if((pos==0&&mem_state!=M_REQUEST)||rx_stop||gap_expired)age<=0;
   else if(gap_tick)age<=age+1'b1;
   if(reply)begin
    if(tx_done)begin
     if(pos==23)begin reply<=0;pos<=0;end
     else if((pos==7&&!info&&!status&&!step_info&&!regs_ok&&!mem_ok)||(pos==8&&(status||mem_ok))||
             (pos==9&&step_info)||(pos==16&&info)||(pos==21&&regs_ok))pos<=22;
     else pos<=pos+1'b1;
    end
   end else if(mem_state==M_REQUEST)begin
    // Grant timeout shares the parser millisecond counter. Never time out
    // an accepted transaction locally: the mailbox owns completion/timeout.
    if(!mem_allowed)begin
     control_error<=2;mem_state<=M_IDLE;reply<=1;
    end else if(mem_ready)mem_state<=M_WAIT;
    else if(gap_expired)begin
     control_error<=3;mem_state<=M_IDLE;reply<=1;
    end
   end else if(mem_state==M_WAIT)begin
    if(!mem_allowed)regs_valid<=0;
    if(mem_rsp_valid)begin
     control_error<=mem_error?2'd3:(!regs_valid||!mem_allowed)?2'd2:2'd0;
     status_snapshot<=mem_rdata;
     mem_state<=M_IDLE;reply<=1;
    end
   end else if(gap_expired)pos<=0;
   else if(rx_stop)begin
    if(!rx_sync)begin if(pos!=12)pos<=0;end
    else case(pos)
     0:if(shift==8'h55)pos<=1;
     1:if(shift==8'haa)begin pos<=2;end
       else if(shift!=8'h55)pos<=0;
     2:if(shift==1)begin pos<=3;end else pos<=12;
     3:begin command<=shift;pos<=4;end
     4:begin sequence_id<=shift;pos<=5;end
     5:if(shift==(mem_read?8'd3:8'd0))pos<=6;else pos<=12;
     6:if(shift==0)pos<=mem_read?5'd7:5'd10;else pos<=12;
     7,8,9:begin mem_address<={shift,mem_address[23:8]};pos<=pos+1'b1;end
     10:if(shift==crc[7:0])pos<=11;else pos<=0;
     11:begin
      pos<=0;
      if(shift==crc[15:8]&&!command[7])begin
       // Set-level operations are idempotent on an immediate retry.
       // ACK means accepted; STATUS separately confirms the boundary.
       control_error<=0;
       if(step)begin
        // ACK a duplicate of the latest accepted token without dispatching.
        // Old/out-of-order tokens are rejected, and busy rejection consumes none.
        if(step_duplicate)begin end
        else if(sequence_id!=next_step_token)control_error<=1;
        else if(!halt_request||!step_ready||step_result==2'd1)control_error<=2;
        else begin
         step_start<=1;last_step_token<=sequence_id;step_seen<=1;
        end
       end else if(mem_read)begin
        if(mem_address[23])control_error<=3;
        else if(!mem_allowed||!halt_request)control_error<=2;
        else begin mem_state<=M_REQUEST;end
       end else if(regs)begin
        // Allow both guest HALT and illegal mode inspection when debugger-held.
        if(!halt_request||!live_status[6]||step_result==2'd1)control_error<=2;
       end else if(control)begin
        // Do not release the persistent hold during an in-flight STEP.
        if(command[0]&&step_result==2'd1)control_error<=2;
        else halt_request<=!command[0];
       end
       status_snapshot<=step_info?next_step_token:{live_status[6],halt_request,live_status[5:0]};
       step_result_snapshot<=step_result;
       regs_valid<=(regs&&halt_request&&live_status[6]&&step_result!=2'd1)||
                   (mem_read&&halt_request&&mem_allowed&&!mem_address[23]);
       reply<=!(mem_read&&halt_request&&mem_allowed&&!mem_address[23]);
      end
     end
     default:pos<=12;
    endcase
   end
  end
 end
endmodule
