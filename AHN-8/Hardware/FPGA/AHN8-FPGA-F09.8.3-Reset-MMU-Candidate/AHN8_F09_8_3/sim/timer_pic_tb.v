`timescale 1ns/1ps
module timer_pic_tb;
 reg clk=0,rst=1,read_capture=0,write_commit=0,vdp_irq=0,sd_irq=0;
 reg [7:0] addr=0,wdata=0;
 wire irq;wire [7:0] rdata;
 ahn8_timer_pic dut(.write_window(write_commit),.clk(clk),.rst(rst),.addr(addr),.wdata(wdata),
  .read_capture(read_capture),.write_commit(write_commit),.vdp_irq(vdp_irq),.input_irq(1'b0),.ms_tick(),.sd_irq(sd_irq),.irq(irq),.rdata(rdata));
 always #5 clk=~clk;
 task step;begin @(posedge clk);#1;end endtask
 task wr(input [7:0] a,input [7:0] v);begin
  @(negedge clk);addr=a;wdata=v;write_commit=1;
  step();write_commit=0;
 end endtask
 task rd(input [7:0] a,input [7:0] expected);begin
  @(negedge clk);addr=a;read_capture=1;#1;
  if(rdata!==expected)begin $display("FAIL address %h got %h expected %h",a,rdata,expected);$fatal;end
  step();read_capture=0;
 end endtask
 task ticks(input integer n);integer j;begin for(j=0;j<n;j=j+1)step();end endtask
 initial begin
  ticks(3);@(negedge clk);rst=0;
  sd_irq=1;rd(8'h80,8'h40);rd(8'h84,0);rd(8'h86,8'hff);
  wr(8'h82,8'hff);rd(8'h84,8'h40);rd(8'h86,6);
  if(!irq)$fatal(1,"storage IRQ missing");
  vdp_irq=1;rd(8'h84,8'h41);rd(8'h86,0);
  vdp_irq=0;rd(8'h86,6);
  sd_irq=0;wr(8'h82,0);
  // Source 0: level driven by the VDP and gated by PIC mask.
  vdp_irq=1;rd(8'h80,8'h01);rd(8'h86,8'hff);
  wr(8'h82,8'h01);if(!irq)$fatal(1,"VDP IRQ missing");rd(8'h86,8'h00);
  vdp_irq=0;#1;if(irq)$fatal(1,"VDP IRQ did not clear");
  // One-shot timer 0, reload 0: expiration on the first 1 MHz tick.
  wr(8'h82,8'h02);wr(8'h02,8'h00);wr(8'h03,8'h00);
  wr(8'h00,8'h05);ticks(27);
  rd(8'h06,8'h01);rd(8'h80,8'h02);rd(8'h84,8'h02);
  if(!irq)$fatal(1,"timer IRQ missing");rd(8'h86,8'h01);
  wr(8'h06,8'h01);rd(8'h06,8'h00);
  if(irq)$fatal(1,"timer W1C did not clear IRQ");
  // Periodic timer 1 with reload=1, prescaler=10; W1C preserves running.
  wr(8'h11,8'h01);wr(8'h12,8'h01);wr(8'h13,8'h00);
  wr(8'h82,8'h04);wr(8'h10,8'h07);
  ticks(27*21);rd(8'h16,8'h03);rd(8'h86,8'h02);
  wr(8'h16,8'h01);rd(8'h16,8'h02);
  // High-byte commit and start command are distinct operations.
  wr(8'h10,8'h06);wr(8'h12,8'h03);wr(8'h13,8'h01);
  wr(8'h17,8'h01);rd(8'h14,8'h03);rd(8'h15,8'h01);
  wr(8'h17,8'h02);rd(8'h16,8'h00);
  wr(8'h82,8'h00);if(irq)$fatal(1,"mask did not silence IRQ");
  $display("PASS timer/PIC register, countdown, periodic, W1C, mask, VDP and storage source 6");
  $finish;
 end
endmodule
