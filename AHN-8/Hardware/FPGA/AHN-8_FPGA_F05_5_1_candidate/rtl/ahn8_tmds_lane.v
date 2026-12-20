// Gowin 10:1 DDR serializer, plus board differential output buffer.
// D0 is transmitted first. All four lanes use the same phase-aligned clocks.
module ahn8_tmds_lane(
 input wire pixel_clk,serial_clk,rst,
 input wire [9:0] symbol,
 output wire p,n
);
 wire serial;
 OSER10 ser(.PCLK(pixel_clk),.FCLK(serial_clk),.RESET(rst),
  .D0(symbol[0]),.D1(symbol[1]),.D2(symbol[2]),.D3(symbol[3]),
  .D4(symbol[4]),.D5(symbol[5]),.D6(symbol[6]),.D7(symbol[7]),
  .D8(symbol[8]),.D9(symbol[9]),.Q(serial));
 defparam ser.GSREN="false",ser.LSREN="true";
 ELVDS_OBUF outbuf(.I(serial),.O(p),.OB(n));
endmodule
