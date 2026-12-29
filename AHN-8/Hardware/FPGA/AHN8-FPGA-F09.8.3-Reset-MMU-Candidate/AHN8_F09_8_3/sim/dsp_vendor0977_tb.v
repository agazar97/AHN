// Run without AHN8_DSP_BEHAVIORAL/VERILATOR to exercise Gowin ALU54D.
`timescale 1ns/1ps
module dsp_vendor0977_tb;
 reg [53:0] a,b;
 wire [53:0] y;
 reg [53:0] expected;
 integer i;
 ahn8_timer_dsp_add54 dut(.a(a),.b(b),.y(y));
 task check;
  input [53:0] av,bv;
  begin
   a=av;b=bv;expected=av+bv;
   #20;
   if(y!==expected)begin
    $display("FAIL ALU54D a=%h b=%h y=%h expected=%h",a,b,y,expected);
    $fatal(1);
   end
  end
 endtask
 initial begin
  check(0,0);
  check(1,1);
  check(54'h3fffffffffffff,1);
  check(54'h3fffffffffffff,54'h3fffffffffffff);
  for(i=0;i<54;i=i+1)begin
   check(54'd1<<i,54'd1<<i);
   check((54'd1<<i)-1,1);
  end
  for(i=0;i<10000;i=i+1)check({$random,$random},{$random,$random});
  $display("PASS vendor ALU54D combinational bypass: 10112 vectors");
  $finish;
 end
endmodule
