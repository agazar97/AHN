module mmu_compare(
 input wire clk,rst,cold_start,ext_initialized,audio_tick,req_valid,req_write,allow,
 input wire [15:0] req_addr,input wire [7:0] req_wdata,
 output wire pending,mismatch,commit,initialized,fault,pic_irq,window,timer_write,apu_busy,
 output wire [7:0] rsp_rdata);
 wire pico_rx=1'b1; wire pico_tx;
 wire sd_miso=1'b1;
 wire sd_sclk,sd_mosi,sd_cs_n,sd_activity,sd_ready;
 wire cpu_slot;
 wire debug_ms_tick;
 ahn8_slot scheduler(.clk(clk),.rst(rst||!initialized||fault),.slot(cpu_slot));
 wire rsp_ready;
 assign commit=req_valid && cpu_slot && rsp_ready && allow;
 wire raster_event=0,sprite_overflow=0,ext_ready=1,ext_rsp_valid=1,ext_error=0;
 wire [7:0] ext_rdata=8'ha5,vdp_palette_index=0;
 wire [9:0] raster_line=0;
 wire audio_sample_valid,vdp_irq,overlay,ext_valid,ext_write;
 wire [15:0] audio_left,audio_right;
 wire [2:0] vdp_control;
 wire [3:0] vdp_palette_bank;
 wire [8:0] vdp_scroll_x,vdp_scroll_y;
 wire [11:0] vdp_palette_rgb;
 wire [7:0] bank,ext_wdata;
 wire [22:0] ext_addr;
 ahn8_mmu #(.PROGRAM_PAGES(1),.ENABLE_AUDIO(1)) dut(.*);
 wire old_ready,old_init,old_fault,old_irq,old_sample,old_vdp,old_overlay,old_ext,old_write;
 wire [15:0] old_left,old_right;
 wire [2:0] old_ctrl;
 wire [3:0] old_palette;
 wire [8:0] old_x,old_y;
 wire [11:0] old_rgb;
 wire [7:0] old_bank,old_wdata,old_rdata;
 wire [22:0] old_addr;
 mmu_reference_f0616 #(.PROGRAM_PAGES(1),.ENABLE_AUDIO(1)) gold(
  .rsp_ready(old_ready),.rsp_rdata(old_rdata),.initialized(old_init),.fault(old_fault),
  .pic_irq(old_irq),.audio_sample_valid(old_sample),.audio_left(old_left),.audio_right(old_right),
  .vdp_irq(old_vdp),.vdp_control(old_ctrl),.vdp_palette_bank(old_palette),
  .vdp_scroll_x(old_x),.vdp_scroll_y(old_y),.vdp_palette_rgb(old_rgb),.overlay(old_overlay),
  .bank(old_bank),.ext_valid(old_ext),.ext_write(old_write),.ext_addr(old_addr),.ext_wdata(old_wdata),.*);
 assign pending=|dut.timer_pic.pending;
 assign window=dut.timer_window;
 assign timer_write=dut.timer_pic.write_commit;
 assign apu_busy=!dut.apu_ready;
 assign mismatch=({rsp_ready,rsp_rdata,initialized,fault,pic_irq,audio_sample_valid,
  audio_left,audio_right,vdp_irq,vdp_control,vdp_palette_bank,vdp_scroll_x,vdp_scroll_y,
  vdp_palette_rgb,overlay,bank,ext_valid,ext_write,ext_addr,ext_wdata,timer_write}
 !=={old_ready,old_rdata,old_init,old_fault,old_irq,old_sample,old_left,old_right,
  old_vdp,old_ctrl,old_palette,old_x,old_y,old_rgb,old_overlay,old_bank,old_ext,
  old_write,old_addr,old_wdata,gold.timer_pic.write_commit}) ||
  (timer_write && !window) || (dut.timer_pic.us_tick && |dut.timer_pic.pending);
endmodule
