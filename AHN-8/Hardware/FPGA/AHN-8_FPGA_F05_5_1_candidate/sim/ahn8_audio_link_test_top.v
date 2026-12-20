module ahn8_audio_link_test_top(
 input wire sys_clk,sys_rst,serial_clk,serial_rst,
 input wire [7:0] addr,wdata,input wire write_commit,
 output wire ready,sample_tick,sample_valid,
 output wire [15:0] left,right,output wire bclk,lrclk,data,underrun
);
 ahn8_apu_f050 apu(.clk(sys_clk),.rst(sys_rst),.sample_tick(sample_tick),
 .addr(addr),.wdata(wdata),.write_commit(write_commit),.rdata(),.ready(ready),.initialized(),
 .sample_valid(sample_valid),.left(left),.right(right));
 ahn8_i2s_link link(.sys_clk(sys_clk),.sys_rst(sys_rst),.serial_clk(serial_clk),.serial_rst(serial_rst),
 .sample_valid(sample_valid),.left(left),.right(right),.sample_tick(sample_tick),
 .bclk(bclk),.lrclk(lrclk),.data(data),.underrun(underrun));
endmodule
