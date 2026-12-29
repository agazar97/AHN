module i2s_compare_0951c(
 input wire sys_clk,sys_rst,serial_clk,serial_rst,sample_valid,
 input wire [15:0] left,right,
 output wire [4:0] actual,expected
);
 ahn8_i2s_link dut(sys_clk,sys_rst,serial_clk,serial_rst,sample_valid,left,right,
   actual[4],actual[3],actual[2],actual[1],actual[0]);
 i2s_reference_f0951b ref_link(sys_clk,sys_rst,serial_clk,serial_rst,sample_valid,left,right,
   expected[4],expected[3],expected[2],expected[1],expected[0]);
endmodule
