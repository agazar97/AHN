`timescale 1ns/1ps
// Cycle-by-cycle comparison with the exact F06.0.0 timer RTL.
// This is a regression against the baseline, not independent Studio conformance.
module timer_pic_equivalence_tb;
 reg clk=0,rst=1,read_capture=0,write_commit=0,vdp_irq=0;
 reg [7:0] addr=0,wdata=0;
 wire irq_new,irq_ref;
 wire [7:0] data_new,data_ref;
 ahn8_timer_pic dut(.write_window(write_commit),.clk(clk),.rst(rst),.addr(addr),.wdata(wdata),
  .read_capture(read_capture),.write_commit(write_commit),.vdp_irq(vdp_irq),.input_irq(1'b0),.ms_tick(),.sd_irq(1'b0),.irq(irq_new),.rdata(data_new));
 wire irq_old;
 wire [7:0] data_old;
 timer_pic_reference_f0613 old(.clk(clk),.rst(rst),.addr(addr),.wdata(wdata),
  .read_capture(read_capture),.write_commit(write_commit),.vdp_irq(vdp_irq),.irq(irq_old),.rdata(data_old));
 timer_pic_reference_f060 gold(.clk(clk),.rst(rst),.addr(addr),.wdata(wdata),
  .read_capture(read_capture),.write_commit(write_commit),.vdp_irq(vdp_irq),.irq(irq_ref),.rdata(data_ref));
 always #5 clk=~clk;
 integer cycles=0;
 integer j;
 task check_outputs;
  begin
   if(data_new!==data_old || irq_new!==irq_old || data_new!==data_ref || irq_new!==irq_ref)
    $fatal(1,"Mismatch cycle %0d addr %h new=%h ref=%h IRQ=%b/%b",cycles,addr,data_new,data_ref,irq_new,irq_ref);
  end
 endtask
 always @(posedge clk)if(!rst && dut.us_tick && |dut.pending)
  $fatal(1,"Pending timer at next tick");
 // Reconstruct every row while writes are outstanding, independently
 // of the current MMIO read address. Compare to the parallel implementation.
 wire [15:0] effective_count[0:3];
 wire [13:0] effective_phase[0:3];
 wire [2:0] effective_scale[0:3];
 genvar krow;
 generate for(krow=0;krow<4;krow=krow+1)begin:check_row
  wire waiting_row=dut.pending[krow];
  wire loading=waiting_row && dut.auto_load[krow];
  wire at_zero=dut.live_phase[krow]==0;
  assign effective_scale[krow]=!dut.valid_word[krow] ? 3'd0 :
       loading ? dut.prescale[krow] : dut.live_scale[krow];
  assign effective_count[krow]=!dut.valid_word[krow] ? 16'd0 :
       loading ? dut.reload[krow] : dut.live_count[krow]-
       {15'b0,waiting_row && at_zero && (dut.live_count[krow]!=0)};
  assign effective_phase[krow]=!dut.valid_word[krow] ? 14'd0 :
       !waiting_row ? dut.live_phase[krow] :
       at_zero ? old.period_minus_one(effective_scale[krow]) : dut.live_phase[krow]-14'd1;
 end endgenerate
 integer age=0,max_age=0;
 task cycle(input [7:0] a,input [7:0] d,input r,input w,input v);
  begin
   @(negedge clk);addr=a;wdata=d;read_capture=r;write_commit=w;vdp_irq=v;
   #1;check_outputs();
   @(posedge clk);#1;cycles=cycles+1;check_outputs();
   if(|dut.pending)age=age+1;else age=0;
   if(age>max_age)max_age=age;
   for(j=0;j<4;j=j+1)begin
    if(dut.ctrl[j]!==gold.ctrl[j][2:0] ||
       dut.prescale[j]!==gold.prescale[j][2:0] ||
       old.count[j]!==gold.count[j] ||
       effective_count[j]!==old.count[j] || effective_phase[j]!==old.phase_left[j] ||
       effective_scale[j]!==old.active_prescale[j] ||
       (!dut.pending[j] && dut.valid_word[j] &&
        (dut.live_count[j]!==old.count[j] || dut.live_phase[j]!==old.phase_left[j] ||
         dut.live_scale[j]!==old.active_prescale[j] ||
         dut.phase_zero[j]!== (old.phase_left[j]==0) || dut.count_zero[j]!== (old.count[j]==0))) ||
       (!dut.valid_word[j] && old.count[j]!=0) || dut.reload[j]!==gold.reload[j] ||
       dut.staged_low[j]!==gold.staged[j][7:0] ||
       dut.expired[j]!==gold.expired[j] ||
       dut.latched[j]!==gold.latched[j] ||
       dut.snapshot_high[j]!==gold.snapshot[j][15:8] ||
       (old.phase_left[j] + gold.phase[j]) !== (gold.active_div[j]-14'd1))
     $fatal(1,"Timer state mismatch at cycle %0d timer %0d",cycles,j);
   end
   if(dut.millis!==gold.millis || dut.ms_snapshot!==gold.ms_snapshot[31:8] ||
      dut.ms_latched!==gold.ms_latched || dut.mask!==gold.mask ||
      dut.us_div!==gold.us_div || dut.ms_phase!==gold.ms_phase)
    $fatal(1,"Global state mismatch at cycle %0d",cycles);
  end
 endtask
 task wr(input [7:0] a,input [7:0] d);
  begin cycle(a,d,0,1,0);end
 endtask
 task setup_timer(input [7:0] base,input [7:0] scale,input [15:0] reload_value);
  begin
   wr(base,0);wr(base+1,scale);wr(base+2,reload_value[7:0]);wr(base+3,reload_value[15:8]);wr(base,7);
  end
 endtask
 task sweep;
  integer k;
  begin
   for(k=0;k<256;k=k+1)cycle(k[7:0],0,1,0,k[0]);
  end
 endtask
 integer i;
 reg [31:0] rng=32'h5EED0601;
 initial begin
  repeat(3) @(posedge clk);
  @(negedge clk);rst=0;
  sweep();wr(8'h82,8'hff);
  // Four simultaneous expirations, then W1C on the exact tick.
  while(dut.us_div!=0)cycle(0,0,0,0,0);
  setup_timer(0,0,0);setup_timer(16,0,0);setup_timer(32,0,0);setup_timer(48,0,0);
  while(dut.us_div!=26)cycle(0,0,0,0,0);
  wr(6,1);
  if(dut.raw!==8'h1c)$fatal(1,"W1C collision");
  cycle(8'h34,0,1,0,0);wr(8'h23,2);wr(8'h11,4);wr(8'h37,1);
  // Stress arbitration with a restart every four clocks, covering every tick phase.
  for(i=0;i<27000;i=i+1)begin
   if(i[1:0]==0)wr(7,1);
   else cycle({2'b00,i[3:2],3'b010,i[0]},0,1,0,0);
  end
  // Check that a restart halfway through a pending tick wins and that
  // a reset while work is outstanding invalidates previously written rows.
  while(dut.us_div!=26)cycle(0,0,0,0,0);
  cycle(0,0,0,0,0);wr(8'h37,1);
  if(!(|dut.pending))$fatal(1,"expected work before reset");
  @(negedge clk);rst=1;read_capture=0;write_commit=0;
  repeat(2) @(posedge clk);
  @(negedge clk);rst=0;
  sweep();wr(8'h82,8'hff);
  setup_timer(0,0,1);setup_timer(16,0,2);setup_timer(32,0,3);
  // Force a carry across the snapshot boundary while the last row is pending.
  while(dut.us_div!=0)cycle(0,0,0,0,0);
  setup_timer(48,0,16'h0100);
  wr(8'h37,1);
  while(dut.us_div!=26)cycle(0,0,0,0,0);
  cycle(0,0,0,0,0);cycle(8'h34,0,1,0,0);
  if(data_new!==8'hff)$fatal(1,"pending count low");
  cycle(8'h35,0,1,0,0);
  if(data_new!==0)$fatal(1,"pending count high");
  setup_timer(8'h00,0,16'h0100);
  setup_timer(8'h10,1,16'h0000);
  setup_timer(8'h20,3,16'h0001);
  setup_timer(8'h30,4,16'h0000);
  // Over two maximal prescaler intervals; four timers run concurrently.
  for(i=0;i<27*21000;i=i+1)begin
   if(i==10000)wr(8'h31,2); // change programmed prescale while running
   if(i==35000)wr(8'h12,3); // uncommitted low-byte change
   if(i==38000)wr(8'h13,1); // high-byte commit
   cycle(i[7:0],0,i[4:0]==0,0,i[8]);
  end
  sweep();
  // Deterministic adversarial sequences, including writes concurrent with ticks.
  for(i=0;i<500000;i=i+1)begin
   rng={rng[30:0],rng[31]^rng[21]^rng[1]^rng[0]};
   cycle({2'b00,rng[5:4],1'b0,rng[2:0]},rng[15:8],rng[16],rng[17],rng[18]);
  end
  @(negedge clk);rst=1;read_capture=0;write_commit=0;
  repeat(3) @(posedge clk);
  @(negedge clk);rst=0;
  sweep();
  $display("PASS F06.1.7 versus F06.1.3 and F06.0.0: %0d cycles, max pending age %0d",cycles,max_age);
  $finish;
 end
endmodule
