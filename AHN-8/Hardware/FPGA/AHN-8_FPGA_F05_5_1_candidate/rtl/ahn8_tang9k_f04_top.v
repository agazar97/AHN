// Production-target wrapper for standalone Tang Nano 9K. Requires two vendor IPs.
// Configure plain HS dual-channel, not legacy HS 2CH V2 unless its clk_d is provided.
// Uncomment the following for an IP template with command-ready outputs:
// `define AHN8_HAS_CMD_RDY
// Uncomment only when the generated PSRAM template contains clk_d and PLL clkoutd:
// `define AHN8_HAS_CLK_D
module ahn8_tang9k_f04_top(
 input wire clk_27m,button_n,
 output wire [5:0] led_n,
 output wire i2s_bclk,i2s_lrclk,i2s_data,
 output wire [2:0] tmds_d_p,tmds_d_n,
 output wire tmds_clk_p,tmds_clk_n,
 output wire [1:0] O_psram_ck,O_psram_ck_n,O_psram_cs_n,O_psram_reset_n,
 inout wire [15:0] IO_psram_dq,
 inout wire [1:0] IO_psram_rwds
);
 wire memory_clk,mem_clk,pll_lock;
 `ifdef AHN8_HAS_CLK_D
 wire clk_d;
 `endif
 AHN8_MEM_PLL pll(.clkin(clk_27m),.clkout(memory_clk),.lock(pll_lock)
 `ifdef AHN8_HAS_CLK_D
  ,.clkoutd(clk_d)
 `endif
 );
 // FPGA configuration is the only cold reset. Button requests drained warm reset.
 reg [7:0] por=0;
 reg sys_rst=1'b1;
 always @(posedge clk_27m)begin
  if(!(&por))por<=por+1'b1;
  if(por==8'd254)sys_rst<=1'b0;
 end
 (* async_reg="true" *) reg [1:0] lock_sync=0;
 reg [7:0] lock_count=0;
 reg qualified=0,lost=0;
 always @(posedge clk_27m)begin
  lock_sync<={lock_sync[0],pll_lock};
  if(sys_rst)begin lock_count<=0;qualified<=0;lost<=0;end
  else if(!lock_sync[1])begin lock_count<=0;if(qualified)lost<=1;end
  else if(!qualified)begin
   if(&lock_count)qualified<=1;else lock_count<=lock_count+1'b1;
  end
 end
 wire phy_enable=qualified&&!lost;
 // Assert asynchronously if qualified lock is lost; release synchronously
 // on PSRAM's user clock. System mailbox remains faulted until reconfiguration.
 (* async_reg="true" *) reg [3:0] mem_reset_pipe=4'hF;
 always @(posedge mem_clk or negedge phy_enable)
  if(!phy_enable)mem_reset_pipe<=4'hF;
  else mem_reset_pipe<={mem_reset_pipe[2:0],1'b0};
 wire mem_rst=mem_reset_pipe[3];
 wire [1:0] calib,ready,rd_valid,cmd_en;
 wire [31:0] rd0,rd1,wdata;
 wire write;
 wire [20:0] addr;
 wire [3:0] mask;
 `ifndef AHN8_HAS_CMD_RDY
 assign ready=2'b11;
 `endif
 AHN8_PSRAM_IP psram_instance(
  .clk(clk_27m),.memory_clk(memory_clk),.pll_lock(pll_lock),.rst_n(phy_enable),.clk_out(mem_clk),
  .addr0(addr),.addr1(addr),.cmd0(write),.cmd1(write),.cmd_en0(cmd_en[0]),.cmd_en1(cmd_en[1]),
  .wr_data0(wdata),.wr_data1(wdata),.data_mask0(mask),.data_mask1(mask),
  .rd_data0(rd0),.rd_data1(rd1),.rd_data_valid0(rd_valid[0]),.rd_data_valid1(rd_valid[1]),
  .init_calib0(calib[0]),.init_calib1(calib[1]),
  .O_psram_ck(O_psram_ck),.O_psram_ck_n(O_psram_ck_n),.O_psram_cs_n(O_psram_cs_n),
  .O_psram_reset_n(O_psram_reset_n),.IO_psram_dq(IO_psram_dq),.IO_psram_rwds(IO_psram_rwds)
 `ifdef AHN8_HAS_CMD_RDY
  ,.cmd_rdy0(ready[0]),.cmd_rdy1(ready[1])
 `endif
 `ifdef AHN8_HAS_CLK_D
  ,.clk_d(clk_d)
 `endif
 );
 wire [5:0] display;
 wire sprite_overflow;wire [11:0] pattern_addr;wire [31:0] pattern_data;wire [8:0] oam_addr;wire [7:0] oam_data;
 wire raster_event; wire [9:0] raster_line;
 wire vdp_req,vdp_ready,vdp_rsp,vdp_error,vdp_urgent;
 wire [22:0] vdp_addr;
 wire [127:0] vdp_data;
 wire [2:0] vdp_control;
 wire [8:0] vdp_scroll_x,vdp_scroll_y;
 wire [3:0] vdp_palette_bank;
 wire [7:0] vdp_palette_index;
 wire [11:0] vdp_palette_rgb;
 wire core_init,core_fault,core_guest_reset;
 wire [23:0] render_rgb;
 wire audio_tick,audio_sample_valid;wire [15:0] audio_left,audio_right;
 ahn8_f03_core #(.VIDEO_DEMO(3),.PROGRAM_PAGES(1),.FRAME_LATCH_LINE(523),.ENABLE_AUDIO(1)) core(.sys_clk(clk_27m),.sys_rst(sys_rst),.mem_clk(mem_clk),.mem_rst(mem_rst),
  .phy_lock_ok(phy_enable),.mem_lock_ok(!mem_rst),.button_n(button_n),
  .audio_tick(audio_tick),.audio_sample_valid(audio_sample_valid),.audio_left(audio_left),.audio_right(audio_right),
  .raster_event(raster_event),.raster_line(raster_line),.vdp_irq(),.sprite_overflow(sprite_overflow),.pattern_addr(pattern_addr),.pattern_data(pattern_data),.oam_addr(oam_addr),.oam_data(oam_data),
  .vdp_control(vdp_control),.vdp_palette_bank(vdp_palette_bank),.vdp_scroll_x(vdp_scroll_x),.vdp_scroll_y(vdp_scroll_y),.vdp_palette_index(vdp_palette_index),.vdp_palette_rgb(vdp_palette_rgb),
  .ip_calib(calib),.ip_ready(ready),.ip_rd_valid(rd_valid),.ip_rd0(rd0),.ip_rd1(rd1),
  .ip_cmd_en(cmd_en),.ip_write(write),.ip_addr(addr),.ip_wdata(wdata),.ip_mask(mask),
  .vdp_valid(vdp_req),.vdp_urgent(vdp_urgent),.vdp_addr(vdp_addr),.vdp_ready(vdp_ready),.vdp_rsp_valid(vdp_rsp),
  .dbg_valid(1'b0),.dbg_write(1'b0),.dbg_addr(23'b0),.dbg_wdata(8'b0),
  .dbg_ready(),.dbg_rsp_valid(),.client_rsp_error(vdp_error),.client_rsp_data(vdp_data),
  .initialized(core_init),.fault(core_fault),.guest_reset(core_guest_reset),.mem_fault_code(),.mem_fault_addr(),.mem_phase(),
  .pc(),.sp(),.retired(),.mode(),.result_written(),.result(),.display(display));
 assign led_n=~display;
 // F.0.4.2.0: guest VRAM bitmap scanout through a pair of line buffers.
 wire video_serial_clk,video_pixel_clk,video_lock;
 ahn8_video_pll video_pll(.clkin(clk_27m),.clkout(video_serial_clk),.lock(video_lock));
 // 5x DDR fast clock to phase-aligned pixel clock.
 // Assert divider reset on loss of lock, release after eight serial
 // clock cycles. No system-to-video reset control crossing is needed.
 (* async_reg="true" *) reg [7:0] video_div_pipe=0;
 always @(posedge video_serial_clk or negedge video_lock)
  if(!video_lock)video_div_pipe<=0;
  else video_div_pipe<={video_div_pipe[6:0],1'b1};
 wire video_div_en=video_div_pipe[7];
 CLKDIV video_div(.HCLKIN(video_serial_clk),.RESETN(video_div_en),.CALIB(1'b1),.CLKOUT(video_pixel_clk));
 defparam video_div.DIV_MODE="5",video_div.GSREN="false";
 (* async_reg="true" *) reg [3:0] video_reset_pipe=4'hF;
 always @(posedge video_pixel_clk or negedge video_div_en)
  if(!video_div_en)video_reset_pipe<=4'hF;
  else video_reset_pipe<={video_reset_pipe[2:0],1'b0};
 wire video_rst=video_reset_pipe[3];
 ahn8_i2s_link audio_link(.sys_clk(clk_27m),.sys_rst(sys_rst),.serial_clk(video_serial_clk),.serial_rst(!video_div_en),
  .sample_valid(audio_sample_valid),.left(audio_left),.right(audio_right),.sample_tick(audio_tick),
  .bclk(i2s_bclk),.lrclk(i2s_lrclk),.data(i2s_data),.underrun());
 wire [9:0] video_b,video_g,video_r;
 wire [9:0] raster_x,raster_y;
 ahn8_f04_video_core #(.USE_RENDERER(1)) video(.pixel_clk(video_pixel_clk),.rst(video_rst),.render_rgb(render_rgb),.x(raster_x),.y(raster_y),.de(),.hsync(),.vsync(),.rgb(),
  .tmds_blue(video_b),.tmds_green(video_g),.tmds_red(video_r));
 ahn8_video_line_cdc raster_bridge(.pixel_clk(video_pixel_clk),.pixel_rst(video_rst),
  .x(raster_x),.y(raster_y),.sys_clk(clk_27m),.sys_rst(sys_rst),.line_event(raster_event),.sys_line(raster_line));
 ahn8_vdp_bitmap_scanout scanout(.sys_clk(clk_27m),.sys_rst(sys_rst),.enabled(core_init&&!core_fault&&!core_guest_reset),
  .raster_event(raster_event),.raster_line(raster_line),.control(vdp_control),.palette_bank(vdp_palette_bank),.scroll_x(vdp_scroll_x),.scroll_y(vdp_scroll_y),
  .sprite_overflow(sprite_overflow),.pattern_addr(pattern_addr),.pattern_data(pattern_data),.oam_addr(oam_addr),.oam_data(oam_data),.palette_index(vdp_palette_index),.palette_rgb(vdp_palette_rgb),.req_valid(vdp_req),.req_addr(vdp_addr),
  .urgent(vdp_urgent),.req_ready(vdp_ready),.rsp_valid(vdp_rsp),.rsp_error(vdp_error),.rsp_data(vdp_data),
  .pixel_clk(video_pixel_clk),.pixel_rst(video_rst),.x(raster_x),.y(raster_y),.rgb(render_rgb),
  .lines_completed(),.lines_dropped(),.max_cycles(),.busy());
 ahn8_tmds_lane vb(.pixel_clk(video_pixel_clk),.serial_clk(video_serial_clk),.rst(video_rst),
  .symbol(video_b),.p(tmds_d_p[0]),.n(tmds_d_n[0]));
 ahn8_tmds_lane vg(.pixel_clk(video_pixel_clk),.serial_clk(video_serial_clk),.rst(video_rst),
  .symbol(video_g),.p(tmds_d_p[1]),.n(tmds_d_n[1]));
 ahn8_tmds_lane vr(.pixel_clk(video_pixel_clk),.serial_clk(video_serial_clk),.rst(video_rst),
  .symbol(video_r),.p(tmds_d_p[2]),.n(tmds_d_n[2]));
 ahn8_tmds_lane vc(.pixel_clk(video_pixel_clk),.serial_clk(video_serial_clk),.rst(video_rst),
  .symbol(10'b1111100000),.p(tmds_clk_p),.n(tmds_clk_n));
endmodule
