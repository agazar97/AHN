module mmu_compare0965(
 input wire clk,rst,cold_start,ext_initialized,audio_tick,req_valid,req_write,allow,pico_rx,force_slot,
 input wire [7:0] gpio_in,input wire [1:0] i2c_in,
 input wire [15:0] req_addr,input wire [7:0] req_wdata,
 output wire pending,mismatch,commit,initialized,fault,pic_irq,window,timer_write,apu_busy,check_now,simultaneous_pop,
 output wire [7:0] rsp_rdata);
 wire pico_tx,old_pico_tx;
 wire [7:0] gpio_out,gpio_oe,old_gpio_out,old_gpio_oe;
 wire [1:0] i2c_low,old_i2c_low;
 wire sd_miso=1'b1;
 wire sd_sclk,sd_mosi,sd_cs_n,sd_activity,sd_ready;
 wire old_sclk,old_mosi,old_cs,old_activity,old_sd_ready,old_ms_tick;
 wire cpu_slot,scheduled_slot;
 assign cpu_slot=force_slot||scheduled_slot;
 wire debug_ms_tick;
 ahn8_slot scheduler(.clk(clk),.rst(rst||!initialized||fault),.slot(scheduled_slot));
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
 ahn8_mmu #(.PROGRAM_PAGES(1),.ENABLE_AUDIO(1),.ENABLE_EXT_IO(1)) dut(.commit(req_valid&&cpu_slot&&allow),.*);
 wire old_ready,old_init,old_fault,old_irq,old_sample,old_vdp,old_overlay,old_ext,old_write;
 wire [15:0] old_left,old_right;
 wire [2:0] old_ctrl;
 wire [3:0] old_palette;
 wire [8:0] old_x,old_y;
 wire [11:0] old_rgb;
 wire [7:0] old_bank,old_wdata,old_rdata;
 wire [22:0] old_addr;
 old_ahn8_mmu #(.PROGRAM_PAGES(1),.ENABLE_AUDIO(1),.ENABLE_EXT_IO(1)) gold(
  .gpio_out(old_gpio_out),.gpio_oe(old_gpio_oe),.i2c_low(old_i2c_low),.pico_tx(old_pico_tx),.sd_sclk(old_sclk),.sd_mosi(old_mosi),.sd_cs_n(old_cs),.sd_activity(old_activity),.sd_ready(old_sd_ready),.debug_ms_tick(old_ms_tick),.rsp_ready(old_ready),.rsp_rdata(old_rdata),.initialized(old_init),.fault(old_fault),
  .pic_irq(old_irq),.audio_sample_valid(old_sample),.audio_left(old_left),.audio_right(old_right),
  .vdp_irq(old_vdp),.vdp_control(old_ctrl),.vdp_palette_bank(old_palette),
  .vdp_scroll_x(old_x),.vdp_scroll_y(old_y),.vdp_palette_rgb(old_rgb),.overlay(old_overlay),
  .commit(req_valid&&cpu_slot&&allow),.bank(old_bank),.ext_valid(old_ext),.ext_write(old_write),.ext_addr(old_addr),.ext_wdata(old_wdata),.*);
 assign pending=|dut.timer_pic.pending;
 assign window=dut.timer_window;
 assign timer_write=dut.timer_pic.write_commit;
 assign apu_busy=!dut.apu_ready;
 assign check_now=dut.bridge.got && dut.bridge.phase==4 &&
                  dut.bridge.kind==1 && dut.bridge.length!=0 &&
                  dut.bridge.data==dut.bridge.check_byte;
 assign simultaneous_pop=check_now&&dut.bridge.pop;
 wire side_diff=({dut.bridge.commit,dut.vdp.commit,dut.storage.write_commit,
    dut.audio.apu.write_commit,dut.program_ram.we,dut.timer_pic.write_commit,
    dut.bridge.head,dut.bridge.tail,dut.bridge.overflow,dut.bridge.error,
    dut.bridge.irq,pico_tx,sd_sclk,sd_mosi,sd_cs_n,sd_activity,sd_ready,debug_ms_tick}
   !=={gold.bridge.commit,gold.vdp.commit,gold.storage.write_commit,
    gold.audio.apu.write_commit,gold.program_ram.we,gold.timer_pic.write_commit,
    gold.bridge.head,gold.bridge.tail,gold.bridge.overflow,gold.bridge.error,
    gold.bridge.irq,old_pico_tx,old_sclk,old_mosi,old_cs,old_activity,old_sd_ready,old_ms_tick});
 assign mismatch=side_diff || ({gpio_out,gpio_oe,i2c_low} !== {old_gpio_out,old_gpio_oe,old_i2c_low}) ||({rsp_ready,rsp_rdata,initialized,fault,pic_irq,audio_sample_valid,
  audio_left,audio_right,vdp_irq,vdp_control,vdp_palette_bank,vdp_scroll_x,vdp_scroll_y,
  vdp_palette_rgb,overlay,bank,ext_valid,ext_write,ext_addr,ext_wdata,timer_write}
 !=={old_ready,old_rdata,old_init,old_fault,old_irq,old_sample,old_left,old_right,
  old_vdp,old_ctrl,old_palette,old_x,old_y,old_rgb,old_overlay,old_bank,old_ext,
  old_write,old_addr,old_wdata,gold.timer_pic.write_commit}) ||
  (timer_write && !window) || (dut.timer_pic.us_tick && |dut.timer_pic.pending);
endmodule
