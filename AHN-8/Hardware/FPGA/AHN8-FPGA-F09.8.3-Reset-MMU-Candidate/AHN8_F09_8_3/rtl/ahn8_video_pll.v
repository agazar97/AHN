// Original primitive binding for Tang Nano 9K. Physical build must validate
// 27 MHz / 3 * 14 = 126 MHz, VCO = 504 MHz, serial/pixel ratio 5:1.
module ahn8_video_pll(input wire clkin,output wire clkout,lock);
 wire unused_p,unused_d,unused_d3;
 rPLL rpll_inst(
  .CLKIN(clkin),.CLKFB(1'b0),.RESET(1'b0),.RESET_P(1'b0),
  .FBDSEL(6'b0),.IDSEL(6'b0),.ODSEL(6'b0),
  .PSDA(4'b0),.DUTYDA(4'b0),.FDLY(4'b0),
  .CLKOUT(clkout),.LOCK(lock),.CLKOUTP(unused_p),
  .CLKOUTD(unused_d),.CLKOUTD3(unused_d3));
 defparam rpll_inst.FCLKIN="27";
 defparam rpll_inst.DYN_IDIV_SEL="false",rpll_inst.IDIV_SEL=2;
 defparam rpll_inst.DYN_FBDIV_SEL="false",rpll_inst.FBDIV_SEL=13;
 defparam rpll_inst.DYN_ODIV_SEL="false",rpll_inst.ODIV_SEL=4;
 defparam rpll_inst.PSDA_SEL="0000",rpll_inst.DYN_DA_EN="false",rpll_inst.DUTYDA_SEL="1000";
 defparam rpll_inst.CLKOUT_FT_DIR=1'b1,rpll_inst.CLKOUTP_FT_DIR=1'b1;
 defparam rpll_inst.CLKOUT_DLY_STEP=0,rpll_inst.CLKOUTP_DLY_STEP=0;
 defparam rpll_inst.CLKFB_SEL="internal";
 defparam rpll_inst.CLKOUT_BYPASS="false",rpll_inst.CLKOUTP_BYPASS="false",rpll_inst.CLKOUTD_BYPASS="false";
 defparam rpll_inst.DYN_SDIV_SEL=2,rpll_inst.CLKOUTD_SRC="CLKOUT",rpll_inst.CLKOUTD3_SRC="CLKOUT";
 defparam rpll_inst.DEVICE="GW1NR-9C";
endmodule
