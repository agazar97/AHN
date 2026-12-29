// Memory-stage SoC: CPU + 4 MHz scheduler + MMU; peripherals are unassigned.
// External physical memory interface reserved for F.0.3 PSRAM adapter.
module ahn8_memory_system #(
 parameter BANK_COUNT=128, USE_BIOS=1, PROGRAM_PAGES=7, VIDEO_DEMO=0, FRAME_LATCH_LINE=0,ENABLE_AUDIO=0,ENABLE_EXT_IO=0,ENABLE_SPI=0,ENABLE_UART=0
)(
 input wire clk,rst,cold_start,ext_initialized,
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
 input wire [7:0] vdp_palette_index,output wire [11:0] vdp_palette_rgb,
 input wire nmi_edge,irq,debug_hold,
 input wire dbg_reg_prepare,dbg_reg_write, input wire [3:0] dbg_reg_index, input wire [15:0] dbg_reg_value,
 output wire debug_ms_tick,
 output wire [7:0] debug_bank, output wire debug_overlay,
 output wire initialized,fault,
 output wire ext_valid,ext_write,
 output wire [22:0] ext_addr,
 output wire [7:0] ext_wdata,
 input wire ext_ready,ext_rsp_valid,ext_error,
 input wire [7:0] ext_rdata,
 output wire req_valid,req_write,req_fetch,commit,
 output wire [15:0] req_addr,
 output wire [7:0] req_wdata,rsp_rdata,
 output wire rsp_ready,
 output wire slot,
 output wire [1:0] mode,
 output wire [15:0] pc,sp,
 output wire [4:0] flags,
 output wire [63:0] registers,retired,
 output wire boundary,
 output wire event_valid,
 output wire [2:0] event_kind,
 output wire [15:0] event_start,
 output wire [31:0] event_raw,
 output wire [2:0] event_length
);
 // Register the CPU reset distribution point to break the POR/MMU/CPU
 // combinational critical path. MMU immediately masks bus ready/valid
 // on reset or fault; the CPU enters reset on the following system edge.
 reg cpu_rst=1'b1;
 always @(posedge clk)cpu_rst<=rst||!initialized||fault;
 wire pic_irq;
 // Same precondition as CPU commit, before the global response-ready
 // signal. CPU's architectural commit output is unchanged and remains
 // visible to the debugger. MMU qualifies intent per addressed device.
 wire commit_intent=req_valid&&slot&&!cpu_rst;
 ahn8_slot scheduler(.clk(clk),.rst(cpu_rst),.slot(slot));
 ahn8_cpu cpu(.clk(clk),.rst(cpu_rst),.cpu_slot(slot),.nmi_edge(nmi_edge),.irq(irq||pic_irq),.debug_hold(debug_hold),
  .dbg_reg_prepare(dbg_reg_prepare),.dbg_reg_write(dbg_reg_write),.dbg_reg_index(dbg_reg_index),.dbg_reg_value(dbg_reg_value),
  .req_valid(req_valid),.req_write(req_write),.req_fetch(req_fetch),.req_addr(req_addr),.req_wdata(req_wdata),
  .rsp_ready(rsp_ready),.rsp_rdata(rsp_rdata),.commit(commit),.mode(mode),.pc(pc),.sp(sp),.flags(flags),
  .registers(registers),.retired(retired),.event_valid(event_valid),.event_kind(event_kind),.event_start(event_start),
  .event_raw(event_raw),.event_length(event_length),.event_error(),.nmi_pending(),.nmi_active(),.nested_depth(),
  .nested_overflow(),.boundary(boundary));
 ahn8_mmu #(.BANK_COUNT(BANK_COUNT),.USE_BIOS(USE_BIOS),.PROGRAM_PAGES(PROGRAM_PAGES),.VIDEO_DEMO(VIDEO_DEMO),.FRAME_LATCH_LINE(FRAME_LATCH_LINE),.ENABLE_AUDIO(ENABLE_AUDIO),.ENABLE_EXT_IO(ENABLE_EXT_IO),.ENABLE_SPI(ENABLE_SPI),.ENABLE_UART(ENABLE_UART)) mmu(.cpu_slot(slot),.clk(clk),.rst(rst),.cold_start(cold_start),
  .gpio_in(gpio_in),.gpio_out(gpio_out),.gpio_oe(gpio_oe),.i2c_in(i2c_in),.i2c_low(i2c_low),
  .spi_miso(spi_miso),.spi_sck(spi_sck),.spi_mosi(spi_mosi),.spi_cs_n(spi_cs_n),
  .uart_rx(uart_rx),.uart_tx(uart_tx),
  .pico_rx(pico_rx),.pico_tx(pico_tx),.debug_ms_tick(debug_ms_tick),
  .sd_miso(sd_miso),.sd_sclk(sd_sclk),.sd_mosi(sd_mosi),.sd_cs_n(sd_cs_n),.sd_activity(sd_activity),.sd_ready(sd_ready),
  .ext_initialized(ext_initialized),.audio_tick(audio_tick),.audio_sample_valid(audio_sample_valid),.audio_left(audio_left),.audio_right(audio_right),.raster_event(raster_event),.raster_line(raster_line),.vdp_irq(vdp_irq),.pic_irq(pic_irq),.sprite_overflow(sprite_overflow),.vdp_control(vdp_control),.vdp_palette_bank(vdp_palette_bank),.vdp_scroll_x(vdp_scroll_x),.vdp_scroll_y(vdp_scroll_y),.vdp_palette_index(vdp_palette_index),.vdp_palette_rgb(vdp_palette_rgb),.req_valid(req_valid),.req_write(req_write),.req_addr(req_addr),.req_wdata(req_wdata),
  .commit(commit_intent),.rsp_ready(rsp_ready),.rsp_rdata(rsp_rdata),.initialized(initialized),.fault(fault),
  .bank(debug_bank),.overlay(debug_overlay),.ext_valid(ext_valid),.ext_write(ext_write),.ext_addr(ext_addr),
  .ext_wdata(ext_wdata),.ext_ready(ext_ready),.ext_rsp_valid(ext_rsp_valid),.ext_error(ext_error),.ext_rdata(ext_rdata));
endmodule
