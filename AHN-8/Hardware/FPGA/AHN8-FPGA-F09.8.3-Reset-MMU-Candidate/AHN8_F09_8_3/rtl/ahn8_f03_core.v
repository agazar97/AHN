// Vendor-independent memory-stage SoC. Physical clients use 23-bit byte addresses.
// Physical VDP and debug clients are separate from CPU execution hold.
module ahn8_f03_core #(
 parameter USE_BIOS=0,PROGRAM_PAGES=4,VIDEO_DEMO=0,FRAME_LATCH_LINE=0,ENABLE_AUDIO=0,ENABLE_EXT_IO=0,ENABLE_SPI=0,ENABLE_UART=0,
 parameter [18:0] BIST_LAST_LINE=19'h7FFFF,
 parameter INIT_TIMEOUT=270000000,REQ_TIMEOUT=270000
)(
 input wire sys_clk,sys_rst,mem_clk,mem_rst,phy_lock_ok,mem_lock_ok,button_n,
 input wire [7:0] gpio_in, output wire [7:0] gpio_out,gpio_oe,
 input wire [1:0] i2c_in, output wire [1:0] i2c_low,
 input wire spi_miso, output wire spi_sck,spi_mosi,spi_cs_n,
 input wire uart_rx, output wire uart_tx,
 input wire pico_rx, output wire pico_tx,
 input wire sd_miso, output wire sd_sclk,sd_mosi,sd_cs_n,sd_activity,sd_ready,
 input wire audio_tick, output wire audio_sample_valid, output wire [15:0] audio_left,audio_right,
 input wire raster_event, input wire [9:0] raster_line,
 output wire vdp_irq, input wire sprite_overflow,
 output wire [2:0] vdp_control, output wire [3:0] vdp_palette_bank,
 output wire [8:0] vdp_scroll_x,vdp_scroll_y,
 input wire [11:0] pattern_addr,output wire [31:0] pattern_data,
 input wire [8:0] oam_addr,output wire [7:0] oam_data,
 input wire [7:0] vdp_palette_index,output wire [11:0] vdp_palette_rgb,
 input wire [1:0] ip_calib,ip_ready,ip_rd_valid,
 input wire [31:0] ip_rd0,ip_rd1,
 output wire [1:0] ip_cmd_en,
 output wire ip_write,
 output wire [20:0] ip_addr,
 output wire [31:0] ip_wdata,
 output wire [3:0] ip_mask,
 input wire vdp_valid,vdp_urgent,
 input wire [22:0] vdp_addr,
 output wire vdp_ready,vdp_rsp_valid,
 input wire dbg_valid,dbg_write,dbg_reg_prepare,dbg_reg_write,
 input wire [22:0] dbg_addr,
 input wire [7:0] dbg_wdata,
 output wire dbg_ready,dbg_rsp_valid,
 output wire [7:0] dbg_rdata, output wire debugger_mem_allowed,
 output wire client_rsp_error,
 output wire [127:0] client_rsp_data,
 output wire debug_ms_tick,
 input wire debugger_reset_start,
 output wire [7:0] debugger_bank, output wire debugger_overlay,
 input wire debugger_hold, output wire debugger_halted,debugger_break_boundary,
 input wire debugger_step_start, output wire debugger_step_ready,
 output reg [1:0] debugger_step_result,
 output wire initialized,fault,guest_reset,
 output wire [3:0] mem_fault_code,
 output wire [22:0] mem_fault_addr,
 output wire [2:0] mem_phase,
 output wire [15:0] pc,sp,
 output wire [63:0] debugger_registers, output wire [4:0] debugger_flags,
 output wire [63:0] retired,
 output wire [1:0] mode,
 output reg result_written,
 output reg [7:0] result,
 output wire [5:0] display
);
 reg cold_sent;
 always @(posedge sys_clk)if(sys_rst)cold_sent<=0;else cold_sent<=1;
 wire cold_start=!sys_rst&&!cold_sent;
 wire ext_valid,ext_write,ext_ready,ext_rsp_valid,ext_error;
 wire [22:0] ext_addr;
 wire [7:0] ext_wdata,ext_rdata;
 wire mirror_initialized;
 wire mmu_fault,cdc_init,cdc_fault,cdc_busy,arb_busy;
 wire cpu_boundary,debug_hold,quiesce;
 // A hold never gates clocks or cancels an outstanding bus transfer.
 // CPU already accepts debug_hold only in BOUND, before IRQ/fetch.
 assign debugger_break_boundary=cpu_boundary&&initialized&&!fault&&!guest_reset&&!sys_rst&&!debug_hold&&mode==0;
 wire halt_boundary=debugger_hold&&cpu_boundary&&initialized&&!fault&&!guest_reset&&!sys_rst;
 assign debugger_step_ready=halt_boundary&&!debug_hold&&mode==0&&debugger_step_result!=2'd1;
 wire step_release=debugger_step_start&&debugger_step_ready;
 assign debugger_halted=halt_boundary&&!step_release;
 assign debugger_mem_allowed=debugger_halted&&!quiesce&&debugger_step_result!=2'd1;
 // BOUND dispatch is independent of cpu_slot. Release it for exactly one
 // system edge; reassert hold before any subsequent boundary is dispatched.
 // A pending IRQ entry is itself one boundary-to-boundary operation.
 // Result: 0 no step, 1 running, 2 boundary reached, 3 aborted.
 always @(posedge sys_clk)begin
  if(sys_rst)debugger_step_result<=0;
  else if(debugger_step_start)debugger_step_result<=step_release?2'd1:2'd3;
  else if(debugger_step_result==2'd1)begin
   if(fault||guest_reset||!initialized)debugger_step_result<=2'd3;
   else if(cpu_boundary)debugger_step_result<=2'd2;
  end
 end
 wire commit,req_write;
 wire [15:0] req_addr;
 wire [7:0] req_wdata;
 assign fault=mmu_fault||cdc_fault;
 ahn8_warm_reset reset_control(.clk(sys_clk),.rst(sys_rst),.button_n(button_n),
  .initialized(initialized),.fault(fault),.boundary(cpu_boundary),.busy(arb_busy||cdc_busy),.remote_request(debugger_reset_start),
  .debug_hold(debug_hold),.quiesce(quiesce),.guest_reset(guest_reset));
 ahn8_memory_system #(.BANK_COUNT(128),.USE_BIOS(USE_BIOS),.PROGRAM_PAGES(PROGRAM_PAGES),.VIDEO_DEMO(VIDEO_DEMO),.FRAME_LATCH_LINE(FRAME_LATCH_LINE),.ENABLE_AUDIO(ENABLE_AUDIO),.ENABLE_EXT_IO(ENABLE_EXT_IO),.ENABLE_SPI(ENABLE_SPI),.ENABLE_UART(ENABLE_UART)) system_core(
  .clk(sys_clk),.rst(sys_rst||guest_reset),.cold_start(cold_start),.ext_initialized(cdc_init&&mirror_initialized),
  .gpio_in(gpio_in),.gpio_out(gpio_out),.gpio_oe(gpio_oe),.i2c_in(i2c_in),.i2c_low(i2c_low),
  .spi_miso(spi_miso),.spi_sck(spi_sck),.spi_mosi(spi_mosi),.spi_cs_n(spi_cs_n),
  .uart_rx(uart_rx),.uart_tx(uart_tx),
  .pico_rx(pico_rx),.pico_tx(pico_tx),.debug_ms_tick(debug_ms_tick),.debug_bank(debugger_bank),.debug_overlay(debugger_overlay),
  .sd_miso(sd_miso),.sd_sclk(sd_sclk),.sd_mosi(sd_mosi),.sd_cs_n(sd_cs_n),.sd_activity(sd_activity),.sd_ready(sd_ready),
  .audio_tick(audio_tick),.audio_sample_valid(audio_sample_valid),.audio_left(audio_left),.audio_right(audio_right),
  .raster_event(raster_event),.raster_line(raster_line),.vdp_irq(vdp_irq),.sprite_overflow(sprite_overflow),.vdp_control(vdp_control),.vdp_palette_bank(vdp_palette_bank),.vdp_scroll_x(vdp_scroll_x),.vdp_scroll_y(vdp_scroll_y),.vdp_palette_index(vdp_palette_index),.vdp_palette_rgb(vdp_palette_rgb),
  .nmi_edge(1'b0),.irq(1'b0),.debug_hold(debug_hold||(debugger_hold&&!step_release)),.initialized(initialized),.fault(mmu_fault),
  .dbg_reg_prepare(dbg_reg_prepare&&debugger_mem_allowed),.dbg_reg_write(dbg_reg_write&&debugger_mem_allowed),.dbg_reg_index(dbg_addr[19:16]),.dbg_reg_value(dbg_addr[15:0]),
  .ext_valid(ext_valid),.ext_write(ext_write),.ext_addr(ext_addr),.ext_wdata(ext_wdata),
  .ext_ready(ext_ready),.ext_rsp_valid(ext_rsp_valid),.ext_error(ext_error),.ext_rdata(ext_rdata),
  .req_valid(),.req_write(req_write),.req_fetch(),.commit(commit),.req_addr(req_addr),.req_wdata(req_wdata),
  .rsp_rdata(),.rsp_ready(),.slot(),.mode(mode),.pc(pc),.sp(sp),.flags(debugger_flags),.registers(debugger_registers),.retired(retired),
  .boundary(cpu_boundary),.event_valid(),.event_kind(),.event_start(),.event_raw(),.event_length());
 wire [2:0] ready,rsp_valid;
 wire b_valid,b_write,b_line,b_ready,b_rsp_valid,b_rsp_error;
 wire [22:0] b_addr;
 wire [7:0] b_wdata;
 wire [127:0] b_rsp_data;
 ahn8_vdp_local local_vram(.clk(sys_clk),.rst(sys_rst),.wr(b_rsp_valid&&!b_rsp_error&&b_write),
  .addr(b_addr),.data(b_wdata),.pattern_addr(pattern_addr),.pattern_data(pattern_data),
  .oam_addr(oam_addr),.oam_data(oam_data),.initialized(mirror_initialized));
 assign {dbg_ready,vdp_ready,ext_ready}=ready;
 assign {dbg_rsp_valid,vdp_rsp_valid,ext_rsp_valid}=rsp_valid;
 assign ext_error=client_rsp_error;
 // The arbiter holds b_addr through the owner response edge, including
 // when the next requester is accepted on that edge. Both byte clients
 // sample only on their own rsp_valid, so share the existing byte selector.
 assign ext_rdata=client_rsp_data[{b_addr[3:0],3'b0}+:8];
 assign dbg_rdata=ext_rdata;
 ahn8_mem_arbiter arbiter(.clk(sys_clk),.rst(sys_rst),.enabled(cdc_init&&!guest_reset&&!mmu_fault),
  .backend_fault(cdc_fault),.vdp_urgent(vdp_urgent&&!quiesce),.valid({dbg_valid&&!quiesce,vdp_valid&&!quiesce,ext_valid}),
  .write({dbg_write,1'b0,ext_write}),.line(3'b010),.addr({dbg_addr,vdp_addr,ext_addr}),
  .wdata({dbg_wdata,8'b0,ext_wdata}),.ready(ready),.rsp_valid(rsp_valid),.rsp_error(client_rsp_error),
  .rsp_data(client_rsp_data),.busy(arb_busy),.b_valid(b_valid),.b_write(b_write),.b_line(b_line),
  .b_addr(b_addr),.b_wdata(b_wdata),.b_ready(b_ready),.b_rsp_valid(b_rsp_valid),.b_rsp_error(b_rsp_error),.b_rsp_data(b_rsp_data));
 wire m_valid,m_write,m_line,m_ready,m_rsp_valid,m_rsp_error,mem_init,mem_fault;
 wire [22:0] m_addr;
 wire [7:0] m_wdata;
 wire [127:0] m_rsp_data;
 ahn8_mem_cdc #(.INIT_TIMEOUT(INIT_TIMEOUT),.REQ_TIMEOUT(REQ_TIMEOUT),.RAW_LINE(1),.DIRECT_LINE(1)) mailbox(
  .s_clk(sys_clk),.s_rst(sys_rst),.m_clk(mem_clk),.m_rst(mem_rst),.phy_lock_ok(phy_lock_ok),
  .m_initialized(mem_init),.m_fault(mem_fault),.s_valid(b_valid),.s_write(b_write),.s_line(b_line),
  .s_addr(b_addr),.s_wdata(b_wdata),.s_ready(b_ready),.s_initialized(cdc_init),
  .s_rsp_valid(b_rsp_valid),.s_rsp_error(b_rsp_error),.s_rsp_data(b_rsp_data),.s_fault(cdc_fault),.s_busy(cdc_busy),
  .m_valid(m_valid),.m_write(m_write),.m_line(m_line),.m_addr(m_addr),.m_wdata(m_wdata),
  .m_ready(m_ready),.m_rsp_valid(m_rsp_valid),.m_rsp_error(m_rsp_error),.m_rsp_data(m_rsp_data));
 ahn8_psram_engine #(.LAST_LINE(BIST_LAST_LINE),.RAW_LINE(1)) engine(.clk(mem_clk),.rst(mem_rst),.lock_ok(mem_lock_ok),
  .ip_calib(ip_calib),.ip_ready(ip_ready),.ip_rd_valid(ip_rd_valid),.ip_rd0(ip_rd0),.ip_rd1(ip_rd1),
  .ip_cmd_en(ip_cmd_en),.ip_write(ip_write),.ip_addr(ip_addr),.ip_wdata(ip_wdata),.ip_mask(ip_mask),
  .req_valid(m_valid),.req_write(m_write),.req_line(m_line),.req_addr(m_addr),.req_wdata(m_wdata),
  .req_ready(m_ready),.rsp_valid(m_rsp_valid),.rsp_data(m_rsp_data),.rsp_error(m_rsp_error),
  .initialized(mem_init),.fault(mem_fault),.fault_code(mem_fault_code),.fault_addr(mem_fault_addr),.phase(mem_phase));
 reg [24:0] blink;
 always @(posedge sys_clk)begin
  if(sys_rst)blink<=0;else blink<=blink+1'b1;
  if(sys_rst||guest_reset)begin result_written<=0;result<=0;end
  else if(commit&&req_write&&req_addr==16'hFF00)begin result_written<=1;result<=req_wdata;end
 end
 // Logical LED bits: 01/20 alternating while BIST; 2A pass, 15 fail;
 // all flashing means hardware fault. Do not interpret simulator phase asynchronously.
 assign display=fault?(blink[22]?6'h3F:6'h00):
  !initialized?(blink[21]?6'h01:6'h20):
  guest_reset?6'h0C:result_written?result[5:0]:(mode==2?(blink[22]?6'h15:6'h00):6'h03);
endmodule
