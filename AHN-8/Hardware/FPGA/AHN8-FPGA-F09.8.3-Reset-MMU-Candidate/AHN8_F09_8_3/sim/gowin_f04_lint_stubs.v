// Port/parameter-only stubs to syntax-check the full F04 top with Verilator.
// Not hardware models. Never add these to the Gowin project or simulation.
module rPLL #(parameter FCLKIN="27",DYN_IDIV_SEL="false",IDIV_SEL=0,DYN_FBDIV_SEL="false",FBDIV_SEL=0,
 DYN_ODIV_SEL="false",ODIV_SEL=4,PSDA_SEL="0000",DYN_DA_EN="false",DUTYDA_SEL="1000",
 CLKOUT_FT_DIR=1'b1,CLKOUTP_FT_DIR=1'b1,CLKOUT_DLY_STEP=0,CLKOUTP_DLY_STEP=0,
 CLKFB_SEL="internal",CLKOUT_BYPASS="false",CLKOUTP_BYPASS="false",CLKOUTD_BYPASS="false",
 DYN_SDIV_SEL=2,CLKOUTD_SRC="CLKOUT",CLKOUTD3_SRC="CLKOUT",DEVICE="GW1NR-9C")
 (input CLKIN,CLKFB,RESET,RESET_P,input [5:0] FBDSEL,IDSEL,ODSEL,input [3:0] PSDA,DUTYDA,FDLY,
 output CLKOUT,LOCK,CLKOUTP,CLKOUTD,CLKOUTD3);
endmodule
module CLKDIV #(parameter DIV_MODE="2",GSREN="false")(input HCLKIN,RESETN,CALIB,output CLKOUT);
endmodule
module OSER10 #(parameter GSREN="false",LSREN="true")(input PCLK,FCLK,RESET,D0,D1,D2,D3,D4,D5,D6,D7,D8,D9,output Q);
endmodule
module ELVDS_OBUF(input I,output O,OB);
endmodule
module AHN8_PSRAM_IP(input clk,rst_n,memory_clk,pll_lock,
 output [1:0] O_psram_ck,O_psram_ck_n,O_psram_reset_n,O_psram_cs_n,
 inout [1:0] IO_psram_rwds,inout [15:0] IO_psram_dq,
 output init_calib0,init_calib1,clk_out,
 input cmd0,cmd1,cmd_en0,cmd_en1,
 input [20:0] addr0,addr1,input [31:0] wr_data0,wr_data1,
 output [31:0] rd_data0,rd_data1,output rd_data_valid0,rd_data_valid1,
 input [3:0] data_mask0,data_mask1);
endmodule
