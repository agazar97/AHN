// Stereo 16-bit Philips I2S, 48 kHz exact average, 32 BCK/frame.
// Existing 126 MHz serial clock: 63*41 + 42 clocks per stereo frame.
// Bundled data is held by the system-domain producer until next sample.
// A 2FF toggle synchronizer and a full frame of latency separate production
// from consumption. Unavailable samples are replaced by silence.
module ahn8_i2s_link(
 input wire sys_clk,sys_rst,serial_clk,serial_rst,
 input wire sample_valid,input wire [15:0] left,right,
 output reg sample_tick,
 output reg bclk,lrclk,data,
 output reg underrun
);
 reg request_toggle=0;
 (* async_reg="true" *) reg [1:0] req_sync=0;
 reg req_seen=0,response_toggle=0;
 reg [31:0] pcm_payload=0;
 reg pcm_tag=0;
 reg pending=0;
 // Synchronize serial reset explicitly; suppress request churn while unlocked.
 (* async_reg="true" *) reg [1:0] reset_sync=2'b11;
 always @(posedge sys_clk)begin
  reset_sync<={reset_sync[0],serial_rst};
  req_sync<={req_sync[0],request_toggle};
  sample_tick<=0;
  if(sys_rst||reset_sync[1])begin req_seen<=0;response_toggle<=0;pcm_payload<=0;pcm_tag<=0;pending<=0;end
  else begin
   if(req_sync[1]!=req_seen)begin req_seen<=req_sync[1];sample_tick<=1;pending<=1;end
   if(sample_valid&&pending)begin pcm_payload<={left,right};pcm_tag<=req_seen;response_toggle<=~response_toggle;pending<=0;end
  end
 end
 (* async_reg="true" *) reg [1:0] rsp_sync=0;
 reg rsp_seen;
 reg fresh;
 // Six-bit maximal-length LFSR interval timer. Seeds 17 and 40
 // reach state 1 after 39 and 40 advances respectively. A registered
 // due flag triggers the following edge (41/42 serial clocks).
 reg [5:0] half_lfsr;
 // F09.6.1: predecode terminal interval and falling edge through a
 // three-stage control pipeline. Only prepare_shift is BCLK-qualified.
 reg half_due,fall_due,prepare_shift,prepare_due;
 reg reload_long;
 reg at_frame_last,lrclk_next;
 reg accept_pcm;
 reg [3:0] bit_low,bit_high;
 reg right_slot;
 reg [31:0] shift;
 reg started;
 always @(posedge serial_clk)begin
  if(serial_rst)begin
   request_toggle<=0;rsp_sync<=0;rsp_seen<=0;fresh<=0;
   bclk<=1;lrclk<=0;data<=0;half_lfsr<=1;half_due<=1;fall_due<=1;bit_low<=4'b1000;bit_high<=4'b1000;right_slot<=1;shift<=0;started<=0;underrun<=0;
   prepare_shift<=0;prepare_due<=0;reload_long<=0;
   at_frame_last<=1;lrclk_next<=0;accept_pcm<=0;
  end else begin
   rsp_sync<={rsp_sync[0],response_toggle};
   if(rsp_sync[1]!=rsp_seen)begin rsp_seen<=rsp_sync[1];fresh<=1;end
   // Pre-decode bit position and PCM eligibility, independent of edge
   // control. At least 41 serial clocks separate successive edges.
   at_frame_last<=right_slot&&bit_high[3]&&bit_low[3];
   // LRCLK leads the next channel by one bit: positions 14 and 15
   // use the next slot, all other positions use the current slot.
   // Precompute the complete output D, not two priority write enables.
   lrclk_next<=right_slot ^ (bit_high[3] && (bit_low[2] || bit_low[3]));
   // F06.1.5: half_lfsr==1 sets half_due for the NEXT serial edge.
   // Stage the entire raw word with its eligibility one clock before
   // the frame falls. Hold eligibility across all 32 bits. The initial
   // falling edge after reset uses the explicitly cleared shift register.
   // The unique predecessor of 1 in this LFSR is 32. Register the
   // enable so its decode is outside the 32-bit shift-enable path.
   // The interval reload select settles long before the next edge.
   // Removes BCLK from the interval register's combinational D path.
   reload_long<=!bclk && at_frame_last;
   // 48 -> 32 -> 1 -> 2 (due) in this LFSR. Decode one tick early
   // so BCLK only qualifies a registered phase, not a wide compare.
   // prepare_shift advances the existing data pipeline; its delayed
   // pulse enables falling-edge actions, including DATA and LRCLK.
   // The reset fall_due=1 handles the special first edge.
   fall_due<=prepare_shift;
   prepare_due<=half_lfsr==6'd48;
   prepare_shift<=bclk && prepare_due;
   if(prepare_shift)begin
    if(at_frame_last)begin
     shift<=pcm_payload;
     accept_pcm<=started && fresh && (pcm_tag==request_toggle);
    end else shift<={shift[30:0],1'b0};
   end
   if(!half_due)begin
    half_lfsr<={half_lfsr[4:0],half_lfsr[5]^half_lfsr[4]};
    half_due<=half_lfsr==1;
   end else begin
    bclk<=~bclk;
    // The long half interval is immediately before the final rising edge.
    // 41/42-cycle intervals differ by one 126 MHz tick (7.94 ns).
    half_lfsr<=reload_long?6'd40:6'd17;half_due<=0;
   end
   if(fall_due)begin
    bit_low<={bit_low[2:0],bit_low[3]};
    if(bit_low[3])begin
     bit_high<={bit_high[2:0],bit_high[3]};
     if(bit_high[3])right_slot<=!right_slot;
    end
    // LRCK changes one bit earlier than the next MSB.
    lrclk<=lrclk_next;
    // No frame select or asynchronous payload on the output D path.
    data<=accept_pcm && shift[31];
    if(at_frame_last)begin
     request_toggle<=~request_toggle;
     started<=1;
     if(!accept_pcm && started)underrun<=1;
     fresh<=0;
    end
   end
  end
 end
endmodule
