// F09.8.3: half duplex BL702 UART monitor at 27 MHz / 115200 baud.
// One outstanding request. STEP uses a separate monotonic token (mod 256).
// Shared RX/TX bit timer, byte shifter, serial CRC and existing ms tick; no packet RAM.
module ahn8_debug_uart(
 input wire clk, rst, rx, ms_tick,
 output reg tx,
 input wire [6:0] live_status, // bit 6 = core boundary halt confirmed
 input wire sd_active,mmu_overlay, input wire [7:0] mmu_bank,
 output reg reset_start,
 input wire break_boundary, // qualified CPU BOUND before dispatch
 output wire halt_request,
 input wire step_ready, input wire [1:0] step_result,
 output reg step_start,
 input wire [63:0] registers, input wire [15:0] pc,sp, input wire [4:0] flags,
 input wire mem_allowed,mem_ready,mem_rsp_valid,mem_error, input wire [7:0] mem_rdata,
 output wire reg_prepare, reg_write, mem_valid, mem_write, output wire [22:0] mem_addr, output wire [7:0] mem_wdata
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
 wire mem_access=command[7:1]==7'h07; // 0E READ_MEM, 0F WRITE_MEM
 wire break_set=command==8'h0a;
 wire break_info=command==8'h11;
 wire reset_cmd=command==8'h05;
 wire mmu_info=command==8'h12;
 // 0 none/aborted, 1 accepted/draining, 2 reset observed/restarting,
 // 3 new boundary confirmed. The guard avoids observing the old BOUND
 // during the one-cycle registered CPU reset distribution delay.
 reg [1:0] reset_phase;
 reg reset_guard;
 wire reset_busy=reset_phase==1||reset_phase==2;
 wire reg_access=command==8'h10; // WRITE_REG, value_lo/value_hi/index
 wire mem_read=mem_access&&!command[0];
 assign mem_write=mem_access&&command[0];
 // Reuse the reply snapshot byte as write-data storage. A write reply
 // contains only status, so the byte is available until the request
 // has been granted. The arbiter latches it on the acceptance edge.
 assign mem_wdata=status_snapshot;
 localparam [1:0] M_IDLE=0,M_REQUEST=1,M_WAIT=2;
 reg [1:0] mem_state;
 reg [23:0] mem_address;
 assign mem_addr=mem_address[22:0];
 // Reuse the address shift register: low 16 bits = value, bits 19:16 = selector.
 wire reg_range=!(|mem_address[23:20])&&
                (!mem_address[19] ? !(|mem_address[15:8]) :
                (!mem_address[18]&&(!mem_address[17]||(!mem_address[16]&&!(|mem_address[15:5])))));
 wire reg_allowed=mem_allowed&&halt_request&&live_status[6]&&step_result!=2'd1&&!reset_busy;
 wire access_ok=reg_access?reg_allowed:mem_allowed&&halt_request&&!reset_busy;
 wire range_ok=reg_access?reg_range:!mem_address[23];
 wire access_command=mem_access||reg_access;
 // Share the existing three-byte receive shift register (state, address).
 wire payload_command=access_command||break_set||reset_cmd;
 reg hold_latched;
 reg [15:0] break_address;
 reg break_armed,break_hit;
 // Match before BOUND dispatch, not at a registered retirement event.
 // A manual halt masks the comparator (including during single-step).
 wire break_match=break_armed&&!hold_latched&&break_boundary&&(pc==break_address);
 assign halt_request=hold_latched||break_match;
 assign reg_prepare=!rst&&mem_state==M_REQUEST&&reg_access&&reg_allowed;
 assign reg_write=!rst&&mem_state==M_WAIT&&reg_access&&reg_allowed;
 assign mem_valid=mem_state==M_REQUEST&&mem_access&&mem_allowed;
 reg [1:0] control_error,step_result_snapshot;
 wire mem_ok=mem_read&&control_error==0;
 // No register snapshot RAM: the CPU is held for the complete reply.
 // If lock/reset/fault interrupts the halt, the trailing validity byte clears.
 reg regs_valid;

 wire regs_ok=regs&&control_error==0;
 wire [95:0] reg_payload={sp,pc,registers};
 wire [7:0] rf_byte=reg_payload[{~pos[3],pos[2:0],3'b0}+:8];
 reg [7:0] last_step_token;
 reg step_seen;
 wire [7:0] next_step_token=last_step_token+8'd1;
 wire step_duplicate=step_seen&&sequence_id==last_step_token;
 wire [4:0] payload_len=regs_ok?5'd15:info?5'd10:(step_info||mmu_info)?5'd3:break_info?5'd4:(status||mem_ok)?5'd2:5'd1;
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
   7:outbyte=(step||control||regs||access_command||break_set||reset_cmd)?(control_error==0?8'd0:control_error==1?8'd7:control_error==2?8'd8:8'd9):
             (info||status||step_info||break_info||mmu_info)?8'd0:8'd6;
   8:outbyte=info?8'h41:status_snapshot;
   9:outbyte=mmu_info?{5'b0,step_result_snapshot,regs_valid}:break_info?break_address[7:0]:step_info?{6'b0,step_result_snapshot}:8'h48;
   10:outbyte=break_info?break_address[15:8]:8'h4e;
   11:outbyte=8'h38;
   12:outbyte=8'd9;
   13:outbyte=8;
   14:outbyte=3; // build F09.8.3
   15:outbyte=8'hff; // adds WRITE_REG (bit 7)
   16:outbyte=8'd128;
   20:outbyte={1'b0,live_status[5:4],flags};
   21:outbyte={7'b0,regs_valid&&live_status[6]};
   22:outbyte=crc[7:0];
   23:outbyte=crc[15:8];
   default:outbyte=0;
  endcase
  if(regs&&(pos[4:3]==2'b01||pos[4:2]==3'b100))outbyte=rf_byte;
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
  else if(crc_bits!=0)shift<={shift[6:0],shift[7]};
 end
 // UART byte boundaries are at least 116 clocks apart. CRC consumes the
 // high bit while rotating the existing shifter left for eight cycles.
 // Eight rotations restore the original byte before the next UART bit.
 reg [3:0] crc_bits;
 wire good_stop=rx_stop&&rx_sync;
 wire seed=(good_stop&&pos==1&&shift==8'haa)||
           (good_stop&&pos==11&&shift==crc[15:8]&&!command[7]);
 wire feed=(start_tx&&pos>=2&&pos<=21)||
           (good_stop&&((pos==2&&shift==1)||pos==3||pos==4||
                       (pos>=5&&pos<=9)||pos==13));
 wire feedback=crc[15]^shift[7];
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
   reply<=0;hold_latched<=0;step_start<=0;last_step_token<=8'hff;step_seen<=0;
   control_error<=0;step_result_snapshot<=0;regs_valid<=0;mem_state<=M_IDLE;mem_address<=0;
   break_address<=0;break_armed<=0;break_hit<=0;
   reset_start<=0;reset_phase<=0;reset_guard<=0;
  end else begin
   step_start<=0;reset_start<=0;
   if(reply&&regs&&!live_status[6])regs_valid<=0;
   if((pos==0&&mem_state!=M_REQUEST)||rx_stop||gap_expired)age<=0;
   else if(gap_tick)age<=age+1'b1;
   if(reply)begin
    if(tx_done)begin
     if(pos==23)begin reply<=0;pos<=0;end
     else if((pos==7&&!info&&!status&&!step_info&&!break_info&&!mmu_info&&!regs_ok&&!mem_ok)||(pos==8&&(status||mem_ok))||
             (pos==9&&(step_info||mmu_info))||(pos==10&&break_info)||(pos==16&&info)||(pos==21&&regs_ok))pos<=22;
     else pos<=pos+1'b1;
    end
   end else if(mem_state==M_REQUEST)begin
    // Grant timeout shares the parser millisecond counter. Never time out
    // an accepted transaction locally: the mailbox owns completion/timeout.
    if(!access_ok)begin
     control_error<=2;mem_state<=M_IDLE;reply<=1;
    end else if(reg_access)begin
     // CPU stages an internal writeback operation; no architectural edit.
     mem_state<=M_WAIT;
    end else if(mem_ready)mem_state<=M_WAIT;
    else if(gap_expired)begin
     control_error<=3;mem_state<=M_IDLE;reply<=1;
    end
   end else if(mem_state==M_WAIT)begin
    if(reg_access)begin
     // The second qualified edge commits; no memory handshake.
     control_error<=reg_allowed?2'd0:2'd2;
     mem_state<=M_IDLE;reply<=1;
    end else begin
    if(!mem_allowed)regs_valid<=0;
    if(mem_rsp_valid)begin
     control_error<=mem_error?2'd3:(!regs_valid||!mem_allowed)?2'd2:2'd0;
     status_snapshot<=mem_rdata;
     mem_state<=M_IDLE;reply<=1;
    end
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
     5:if(shift==(reset_cmd?8'd1:payload_command?(mem_write?8'd4:8'd3):8'd0))pos<=6;else pos<=12;
     6:if(shift==0)pos<=payload_command?5'd7:5'd10;else pos<=12;
     7,8,9:begin mem_address<={shift,mem_address[23:8]};pos<=reset_cmd?5'd10:pos==9&&mem_write?5'd13:pos+1'b1;end
     13:begin status_snapshot<=shift;pos<=10;end // WRITE_MEM data, then CRC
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
        else if(!hold_latched||!step_ready||step_result==2'd1||reset_busy)control_error<=2;
        else begin
         step_start<=1;last_step_token<=sequence_id;step_seen<=1;
        end
       end else if(reset_cmd)begin
        // Guest must be explicitly held; do not interrupt an active SD
        // transfer. The controller still drains all accepted bus work.
        if(mem_address[23:16]!=0)control_error<=3;
        else if(!hold_latched||!reg_allowed||sd_active)control_error<=2;
        else begin reset_start<=1;reset_phase<=1;reset_guard<=0;end
       end else if(break_set)begin
        // Require an explicit healthy debugger halt: no asynchronous
        // reprogramming while guest execution or STEP is in flight.
        if(mem_address[7:1]!=0)control_error<=3;
        else if(!hold_latched||!reg_allowed)control_error<=2;
        else begin
         break_address<=mem_address[23:8];
         break_armed<=mem_address[0];
         break_hit<=0;
        end
       end else if(access_command)begin
        if(!range_ok)control_error<=3;
        else if(!access_ok)control_error<=2;
        else begin mem_state<=M_REQUEST;end
       end else if(regs)begin
        // Allow both guest HALT and illegal mode inspection when debugger-held.
        if(!halt_request||!live_status[6]||step_result==2'd1||reset_busy)control_error<=2;
       end else if(control)begin
        // Do not release the persistent hold during an in-flight STEP.
        if(command[0]&&(step_result==2'd1||reset_busy))control_error<=2;
        else hold_latched<=!command[0];
       end
       if(!mem_write)status_snapshot<=mmu_info?mmu_bank:break_info?{6'b0,(break_hit||break_match),(break_armed&&!break_match)}:step_info?next_step_token:{live_status[6],halt_request,live_status[5:0]};
       step_result_snapshot<=mmu_info?reset_phase:step_result;
       regs_valid<=mmu_info?mmu_overlay:(regs&&halt_request&&live_status[6]&&step_result!=2'd1)||
                   (mem_access&&halt_request&&mem_allowed&&!mem_address[23]);
       reply<=!(access_command&&access_ok&&range_ok);
      end
     end
     default:pos<=12;
    endcase
   end
   // One-shot breakpoint: latch the existing persistent hold on the
   // same edge which would otherwise dispatch the matching instruction.
   if(break_match)begin
    hold_latched<=1;break_armed<=0;break_hit<=1;
   end
   // Guest reset clears breakpoints, but preserves the previous manual
   // debugger-hold semantics and keeps the address readable.
   if(live_status[2])begin break_armed<=0;break_hit<=0;end
   // Hold stays asserted until explicit RESUME, even after reset. Track
   // the observed guest reset and fresh CPU boundary, not just the ACK.
   if(reset_busy)begin
    if(live_status[1])begin reset_phase<=0;reset_guard<=0;end
    else if(live_status[2])begin reset_phase<=2;reset_guard<=1;end
    else if(reset_phase==1&&!live_status[0])reset_phase<=0;
    else if(reset_phase==2)begin
     if(reset_guard)reset_guard<=0;
     else if(live_status[0]&&live_status[6])reset_phase<=3;
    end
   end
  end
 end
endmodule
