// Vendor-independent integration harness using the same core, raster,
// renderer and video timing as the F04.2.0 board. No vendor PHY primitives.
module ahn8_f042_test_top #(parameter TILE_DEMO=0,ENABLE_AUDIO=0)(
 input wire sys_clk,sys_rst,mem_clk,mem_rst,pixel_clk,pixel_rst,
 input wire audio_tick,output wire audio_sample_valid,output wire [15:0] audio_left,audio_right,
 input wire phy_lock_ok,mem_lock_ok,button_n,
 input wire [1:0] ip_calib,ip_ready,ip_rd_valid,
 input wire [31:0] ip_rd0,ip_rd1,
 input wire pico_rx, output wire pico_tx,
 input wire sd_miso, output wire sd_sclk,sd_mosi,sd_cs_n,sd_activity,sd_ready,
 output wire [1:0] ip_cmd_en,output wire ip_write,
 output wire [20:0] ip_addr,output wire [31:0] ip_wdata,output wire [3:0] ip_mask,
 input wire dbg_valid,dbg_write,input wire [22:0] dbg_addr,input wire [7:0] dbg_wdata,
 output wire dbg_ready,dbg_rsp_valid,client_rsp_error,
 input wire stall_vdp,
 output wire initialized,fault,guest_reset,result_written,output wire [7:0] result,
 output wire [63:0] retired,
 output wire [15:0] pc,
 output wire [9:0] x,y,output wire [23:0] rgb,
 output wire [9:0] tmds_blue,tmds_green,tmds_red,
 output wire [15:0] lines_completed,lines_dropped,output wire [10:0] max_cycles,
 output wire vdp_req,vdp_ready,vdp_rsp,urgent,
 output wire sprite_overflow, vdp_irq,
 output wire irq_entry,irq_return,irq_line,irq_ack,irq_priority_read,
 output wire [15:0] irq_sp,irq_resume,
 output wire [2:0] control
);
 // Simulation-only taps on the CPU's actual vector entry and bus commits.
 assign irq_line=core.system_core.pic_irq;
 assign irq_sp=core.sp;
 assign irq_resume=core.system_core.event_start;
 assign irq_entry=core.system_core.event_valid && core.system_core.event_kind==3;
 assign irq_return=core.system_core.event_valid && core.system_core.event_kind==0 &&
                   core.system_core.event_raw[7:0]==8'h05;
 assign irq_ack=core.commit && core.req_write && core.req_addr==16'hf501 && core.req_wdata==8'h0c;
 assign irq_priority_read=core.commit && !core.req_write && core.req_addr==16'hf386 &&
                          core.system_core.rsp_rdata==6;
 wire [11:0] pattern_addr;wire [31:0] pattern_data;wire [8:0] oam_addr;wire [7:0] oam_data;
 wire raster_event;
 wire [9:0] raster_line;
 wire [22:0] vdp_addr;
 wire [127:0] data;
 wire [3:0] palette_bank;
 wire [8:0] scroll_x,scroll_y;
 wire [7:0] palette_index;
 wire [11:0] palette_rgb;
 wire core_vdp_ready;
 assign vdp_ready=core_vdp_ready&&!stall_vdp;
 ahn8_f03_core #(.VIDEO_DEMO(TILE_DEMO==2?3:TILE_DEMO==1?2:1),.PROGRAM_PAGES(1),.ENABLE_AUDIO(ENABLE_AUDIO),.ENABLE_EXT_IO(1),.ENABLE_SPI(1),.FRAME_LATCH_LINE(523),.BIST_LAST_LINE(19'h01fff)) core(.spi_miso(1'b1),.spi_sck(),.spi_mosi(),.spi_cs_n(),
  .debugger_reset_start(1'b0),.debugger_bank(),.debugger_overlay(),.debugger_hold(1'b0),.debugger_halted(),.debugger_step_start(1'b0),.debugger_step_ready(),.debugger_step_result(),.debugger_registers(),.debugger_flags(),.sys_clk(sys_clk),.sys_rst(sys_rst),.mem_clk(mem_clk),.mem_rst(mem_rst),
  .pico_rx(pico_rx),.pico_tx(pico_tx),.debug_ms_tick(),
  .sd_miso(sd_miso),.sd_sclk(sd_sclk),.sd_mosi(sd_mosi),.sd_cs_n(sd_cs_n),.sd_activity(sd_activity),.sd_ready(sd_ready),
  .phy_lock_ok(phy_lock_ok),.mem_lock_ok(mem_lock_ok),.button_n(button_n),
  .audio_tick(audio_tick),.audio_sample_valid(audio_sample_valid),.audio_left(audio_left),.audio_right(audio_right),
  .raster_event(raster_event),.raster_line(raster_line),.vdp_irq(vdp_irq),.sprite_overflow(sprite_overflow),.pattern_addr(pattern_addr),.pattern_data(pattern_data),.oam_addr(oam_addr),.oam_data(oam_data),
  .vdp_control(control),.vdp_palette_bank(palette_bank),.vdp_scroll_x(scroll_x),.vdp_scroll_y(scroll_y),.vdp_palette_index(palette_index),.vdp_palette_rgb(palette_rgb),
  .ip_calib(ip_calib),.ip_ready(ip_ready),.ip_rd_valid(ip_rd_valid),.ip_rd0(ip_rd0),.ip_rd1(ip_rd1),
  .ip_cmd_en(ip_cmd_en),.ip_write(ip_write),.ip_addr(ip_addr),.ip_wdata(ip_wdata),.ip_mask(ip_mask),
  .vdp_valid(vdp_req&&!stall_vdp),.vdp_urgent(urgent),.vdp_addr(vdp_addr),.vdp_ready(core_vdp_ready),.vdp_rsp_valid(vdp_rsp),
  .dbg_reg_prepare(1'b0),.dbg_reg_write(1'b0),.dbg_valid(dbg_valid),.dbg_write(dbg_write),.dbg_addr(dbg_addr),.dbg_wdata(dbg_wdata),.dbg_rdata(),.debugger_mem_allowed(),.dbg_ready(dbg_ready),.dbg_rsp_valid(dbg_rsp_valid),
  .client_rsp_error(client_rsp_error),.client_rsp_data(data),.initialized(initialized),.fault(fault),.guest_reset(guest_reset),
  .mem_fault_code(),.mem_fault_addr(),.mem_phase(),.pc(pc),.sp(),.retired(retired),.mode(),.result_written(result_written),.result(result),.display());
 ahn8_f04_video_core #(.USE_RENDERER(1),.RGB444(1)) video(.pixel_clk(pixel_clk),.rst(pixel_rst),.render_rgb(rgb),
  .x(x),.y(y),.de(),.hsync(),.vsync(),.rgb(),.tmds_blue(tmds_blue),.tmds_green(tmds_green),.tmds_red(tmds_red));
 ahn8_video_line_cdc raster_bridge(.pixel_clk(pixel_clk),.pixel_rst(pixel_rst),.x(x),.y(y),.sys_clk(sys_clk),.sys_rst(sys_rst),.line_event(raster_event),.sys_line(raster_line));
 ahn8_vdp_bitmap_scanout scanout(.sys_clk(sys_clk),.sys_rst(sys_rst),.enabled(initialized&&!fault&&!guest_reset),
  .raster_event(raster_event),.raster_line(raster_line),.control(control),.palette_bank(palette_bank),.scroll_x(scroll_x),.scroll_y(scroll_y),
  .sprite_overflow(sprite_overflow),.pattern_addr(pattern_addr),.pattern_data(pattern_data),.oam_addr(oam_addr),.oam_data(oam_data),.palette_index(palette_index),.palette_rgb(palette_rgb),.req_valid(vdp_req),.req_addr(vdp_addr),.urgent(urgent),
  .req_ready(vdp_ready),.rsp_valid(vdp_rsp),.rsp_error(client_rsp_error),.rsp_data(data),
  .pixel_clk(pixel_clk),.pixel_rst(pixel_rst),.x(x),.y(y),.rgb(rgb),.lines_completed(lines_completed),.lines_dropped(lines_dropped),.max_cycles(max_cycles),.busy());
endmodule
