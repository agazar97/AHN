// Test-only pin probes. No physical PLL, divider or OSER timing model.
// Use the actual top-level reset logic and all four actual lane instances.
module ahn8_video_pll(input wire clkin,output wire clkout,lock);
 assign clkout=hdmi_reset_probe.serial_clk;
 assign lock=hdmi_reset_probe.locked;
endmodule
module CLKDIV #(parameter DIV_MODE="5",GSREN="false")
 (input wire HCLKIN,RESETN,CALIB,output wire CLKOUT);
 assign CLKOUT=hdmi_reset_probe.pixel_clk;
endmodule
module OSER10 #(parameter GSREN="false",LSREN="true")
 (input wire PCLK,FCLK,RESET,D0,D1,D2,D3,D4,D5,D6,D7,D8,D9,output wire Q);
 // Expose the actual RESET pin on each simulated lane.
 assign Q=RESET;
endmodule
module ELVDS_OBUF(input wire I,output wire O,OB);
 assign O=I;assign OB=~I;
endmodule
// Exercise the real memory PLL wrapper with independently controllable pins.
module rPLL #(parameter FCLKIN="27",DYN_IDIV_SEL="false",IDIV_SEL=0,DYN_FBDIV_SEL="false",FBDIV_SEL=0,
 DYN_ODIV_SEL="false",ODIV_SEL=4,PSDA_SEL="0000",DYN_DA_EN="false",DUTYDA_SEL="1000",
 CLKOUT_FT_DIR=1'b1,CLKOUTP_FT_DIR=1'b1,CLKOUT_DLY_STEP=0,CLKOUTP_DLY_STEP=0,
 CLKFB_SEL="internal",CLKOUT_BYPASS="false",CLKOUTP_BYPASS="false",CLKOUTD_BYPASS="false",
 DYN_SDIV_SEL=2,CLKOUTD_SRC="CLKOUT",CLKOUTD3_SRC="CLKOUT",DEVICE="GW1NR-9C")
 (input CLKIN,CLKFB,RESET,RESET_P,input [5:0] FBDSEL,IDSEL,ODSEL,input [3:0] PSDA,DUTYDA,FDLY,
 output CLKOUT,LOCK,CLKOUTP,CLKOUTD,CLKOUTD3);
 assign CLKOUT=hdmi_reset_probe.phy_clk;
 assign CLKOUTD3=hdmi_reset_probe.div3_clk;
 assign LOCK=hdmi_reset_probe.mem_lock;
 assign CLKOUTD=0;assign CLKOUTP=0;
endmodule
module AHN8_PSRAM_IP(input clk,rst_n,memory_clk,pll_lock,
 output [1:0] O_psram_ck,O_psram_ck_n,O_psram_reset_n,O_psram_cs_n,
 inout [1:0] IO_psram_rwds,inout [15:0] IO_psram_dq,
 output init_calib0,init_calib1,clk_out,
 input cmd0,cmd1,cmd_en0,cmd_en1,
 input [20:0] addr0,addr1,input [31:0] wr_data0,wr_data1,
 output [31:0] rd_data0,rd_data1,output rd_data_valid0,rd_data_valid1,
 input [3:0] data_mask0,data_mask1);
 assign clk_out=hdmi_reset_probe.user_clk;assign init_calib0=0;assign init_calib1=0;
 assign rd_data0=0;assign rd_data1=0;assign rd_data_valid0=0;assign rd_data_valid1=0;
 assign O_psram_ck=0;assign O_psram_ck_n=0;assign O_psram_reset_n=0;assign O_psram_cs_n=0;
endmodule
module hdmi_reset_probe(input wire serial_clk,pixel_clk,locked,
 input wire ref_clk,phy_clk,div3_clk,user_clk,mem_lock,
 output wire ip_init,ip_phy,ip_released,user_reset,ref_ok,failed,preset,
 output wire [3:0] lanes,output wire div_enabled,raster_reset,audio_reset);
 wire [15:0] dq;wire [1:0] rwds;
 ahn8_tang9k_f04_top dut(.spi_miso(1'b1),.spi_sck(),.spi_mosi(),.spi_cs_n(),.clk_27m(ref_clk),.button_n(1'b1),.led_n(),
  .pico_rx(1'b1),.pico_tx(),.debug_rx(1'b1),.debug_tx(),.sd_miso(1'b1),.sd_sclk(),.sd_mosi(),.sd_cs_n(),.sd_activity(),
  .i2s_bclk(),.i2s_lrclk(),.i2s_data(),.tmds_d_p(lanes[2:0]),.tmds_d_n(),
  .tmds_clk_p(lanes[3]),.tmds_clk_n(),.O_psram_ck(),.O_psram_ck_n(),
  .O_psram_cs_n(),.O_psram_reset_n(),.IO_psram_dq(dq),.IO_psram_rwds(rwds));
 assign div_enabled=dut.video_div_en;
 assign audio_reset=dut.audio_link.serial_rst;
 assign raster_reset=dut.video_rst;
 assign preset=dut.tmds_preset;
 assign ip_init=dut.psram_instance.clk;
 assign ip_phy=dut.psram_instance.memory_clk;
 assign ip_released=dut.psram_instance.rst_n;
 assign user_reset=dut.core.mem_rst;
 assign ref_ok=dut.phy_enable;
 assign failed=dut.lost;
endmodule
