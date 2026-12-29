// Average 4 MHz CPU slots on continuous 27 MHz fabric clock (6/7 sys cycles).
// No fabric derived clock; actual memory waits extend guest timing.
module ahn8_slot(input wire clk, rst, output wire slot);
 reg [5:0] phase;
 wire [5:0] sum=phase+6'd4;
 assign slot=!rst && sum>=6'd27;
 always @(posedge clk)begin
  if(rst)phase<=0;else if(slot)phase<=sum-6'd27;else phase<=sum;
 end
endmodule
