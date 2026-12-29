`timescale 1ns/1ps
// Cycle comparison against the exact F09.7.6 timer, including input and SD IRQ.
module timer_compare0977_tb;
 reg clk=0,rst=1,read_capture=0,write_commit=0,write_window=0;
 reg vdp_irq=0,sd_irq=0,input_irq=0;
 reg [7:0] addr=0,wdata=0;
 wire irq_d,irq_g,ms_d,ms_g;
 wire [7:0] data_d,data_g;
 ahn8_timer_pic dut(clk,rst,addr,wdata,read_capture,write_commit,write_window,
  vdp_irq,sd_irq,input_irq,ms_d,irq_d,data_d);
 timer_pic_reference_f0976 gold(clk,rst,addr,wdata,read_capture,write_commit,write_window,
  vdp_irq,sd_irq,input_irq,ms_g,irq_g,data_g);
 always #5 clk=~clk;
 integer cycles=0,j;
 reg [31:0] rng=32'h5eed0977;
 task check;
  begin
   if({irq_d,ms_d,data_d,dut.pending,dut.auto_load,dut.valid_word,dut.phase_zero,dut.count_zero,
       dut.us_div,dut.ms_phase,dut.millis,dut.ms_snapshot,dut.ms_latched,dut.mask} !==
      {irq_g,ms_g,data_g,gold.pending,gold.auto_load,gold.valid_word,gold.phase_zero,gold.count_zero,
       gold.us_div,gold.ms_phase,gold.millis,gold.ms_snapshot,gold.ms_latched,gold.mask})
    $fatal(1,"Mismatch cycle %0d addr %h data %h/%h",cycles,addr,data_d,data_g);
   for(j=0;j<4;j=j+1)begin
    if({dut.ctrl[j],dut.prescale[j],dut.reload[j],dut.staged_low[j],dut.snapshot_high[j],
        dut.latched[j],dut.expired[j]} !==
       {gold.ctrl[j],gold.prescale[j],gold.reload[j],gold.staged_low[j],gold.snapshot_high[j],
        gold.latched[j],gold.expired[j]})$fatal(1,"Timer control mismatch row %0d cycle %0d",j,cycles);
    if(gold.valid_word[j] &&
      {dut.live_count[j],dut.live_phase[j],dut.live_scale[j]} !==
      {gold.live_count[j],gold.live_phase[j],gold.live_scale[j]})
      $fatal(1,"Timer live word mismatch row %0d cycle %0d",j,cycles);
   end
  end
 endtask
 task tick(input [7:0] a,d,input rd,do_write,win);
  begin
   @(negedge clk);addr=a;wdata=d;read_capture=rd;write_commit=do_write;write_window=win;
   rng={rng[30:0],rng[31]^rng[21]^rng[1]^rng[0]};
   vdp_irq=rng[0];sd_irq=rng[1];input_irq=rng[2];
   #1;check();
   @(posedge clk);#1;cycles=cycles+1;check();
  end
 endtask
 task wr(input [7:0] a,d);
  begin
   while(cycles%6!=0)tick(a,0,0,0,0);
   tick(a,d,0,1,1);
  end
 endtask
 task row(input [7:0] base,scale,input [15:0] reload);
  begin
   wr(base,0);wr(base+1,scale);wr(base+2,reload[7:0]);wr(base+3,reload[15:8]);wr(base,7);
  end
 endtask
 integer i;
 initial begin
  repeat(3) @(posedge clk);
  @(negedge clk);rst=0;
  wr(8'h82,8'hff);
  row(0,0,16'h0100);row(16,1,0);row(32,3,1);row(48,4,0);
  // Over two maximal prescaler intervals, including unused reservations.
  for(i=0;i<27*21000;i=i+1)tick(i[7:0],0,i[4:0]==0,0,cycles%6==0);
  // Adversarial valid write windows and MMIO captures.
  for(i=0;i<500000;i=i+1)tick(rng[7:0],rng[15:8],rng[16],
    cycles%6==0&&rng[17],cycles%6==0);
  @(negedge clk);rst=1;read_capture=0;write_commit=0;write_window=0;
  repeat(2) @(posedge clk);
  @(negedge clk);rst=0;
  for(i=0;i<256;i=i+1)tick(i[7:0],0,1,0,cycles%6==0);
  $display("PASS F09.7.7 exact timer comparison: %0d cycles",cycles);
  $finish;
 end
endmodule
