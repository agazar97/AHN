// Test-only integration: real UART monitor + SoC + external PSRAM model.
// The debugger wiring matches the active board top; no new synthesizable
// project module. Shortened startup BIST to keep simulation quick.
module debug_memory_integration(
 input wire sys_clk,sys_rst,mem_clk,mem_rst,phy_lock_ok,mem_lock_ok,button_n,rx,
 output wire tx,initialized,fault,guest_reset,debugger_halted,
 output wire [63:0] retired,
 input wire [1:0] ip_calib,ip_ready,ip_rd_valid,
 input wire [31:0] ip_rd0,ip_rd1,
 output wire [1:0] ip_cmd_en,output wire ip_write,
 output wire [20:0] ip_addr,output wire [31:0] ip_wdata,output wire [3:0] ip_mask
);
 wire reg_prepare,reg_write;
 wire break_boundary,reset_start,mmu_overlay,sd_active;
 wire [7:0] mmu_bank;
 wire hold,step_start,step_ready,ms_tick,allowed,valid,write,ready,rsp,err,sd_ready;
 wire [1:0] step_result,mode;
 wire [22:0] address;
 wire [7:0] wdata,rdata;
 wire [15:0] pc,sp;
 wire [63:0] regs;
 wire [4:0] flags;
 ahn8_debug_uart monitor(.clk(sys_clk),.rst(sys_rst),.ms_tick(ms_tick),.rx(rx),.tx(tx),
  .live_status({debugger_halted,mode,sd_ready,guest_reset,fault,initialized}),.halt_request(hold),.break_boundary(break_boundary),
  .reset_start(reset_start),.sd_active(sd_active),.mmu_bank(mmu_bank),.mmu_overlay(mmu_overlay),
  .step_ready(step_ready),.step_result(step_result),.step_start(step_start),
  .registers(regs),.pc(pc),.sp(sp),.flags(flags),
  .reg_prepare(reg_prepare),.reg_write(reg_write),.mem_allowed(allowed),.mem_valid(valid),.mem_addr(address),.mem_write(write),.mem_wdata(wdata),
  .mem_ready(ready),.mem_rsp_valid(rsp),.mem_error(err),.mem_rdata(rdata));
 ahn8_f03_core #(.PROGRAM_PAGES(1),.BIST_LAST_LINE(19'h01fff)) core(
  .sys_clk(sys_clk),.sys_rst(sys_rst),.mem_clk(mem_clk),.mem_rst(mem_rst),
  .phy_lock_ok(phy_lock_ok),.mem_lock_ok(mem_lock_ok),.button_n(button_n),
  .pico_rx(1'b1),.pico_tx(),.sd_miso(1'b1),.sd_sclk(),.sd_mosi(),.sd_cs_n(),.sd_activity(sd_active),.sd_ready(sd_ready),
  .audio_tick(1'b0),.audio_sample_valid(),.audio_left(),.audio_right(),
  .raster_event(1'b0),.raster_line(10'b0),.vdp_irq(),.sprite_overflow(1'b0),
  .vdp_control(),.vdp_palette_bank(),.vdp_scroll_x(),.vdp_scroll_y(),
  .pattern_addr(12'b0),.pattern_data(),.oam_addr(9'b0),.oam_data(),.vdp_palette_index(8'b0),.vdp_palette_rgb(),
  .ip_calib(ip_calib),.ip_ready(ip_ready),.ip_rd_valid(ip_rd_valid),.ip_rd0(ip_rd0),.ip_rd1(ip_rd1),
  .ip_cmd_en(ip_cmd_en),.ip_write(ip_write),.ip_addr(ip_addr),.ip_wdata(ip_wdata),.ip_mask(ip_mask),
  .vdp_valid(1'b0),.vdp_urgent(1'b0),.vdp_addr(23'b0),.vdp_ready(),.vdp_rsp_valid(),
  .dbg_reg_prepare(reg_prepare),.dbg_reg_write(reg_write),.dbg_valid(valid),.dbg_write(write),.dbg_addr(address),.dbg_wdata(wdata),
  .dbg_ready(ready),.dbg_rsp_valid(rsp),.dbg_rdata(rdata),.debugger_mem_allowed(allowed),.client_rsp_error(err),.client_rsp_data(),
  .debug_ms_tick(ms_tick),.debugger_reset_start(reset_start),.debugger_bank(mmu_bank),.debugger_overlay(mmu_overlay),.debugger_hold(hold),.debugger_break_boundary(break_boundary),.debugger_halted(debugger_halted),
  .debugger_step_start(step_start),.debugger_step_ready(step_ready),.debugger_step_result(step_result),
  .initialized(initialized),.fault(fault),.guest_reset(guest_reset),.mem_fault_code(),.mem_fault_addr(),.mem_phase(),
  .pc(pc),.sp(sp),.debugger_registers(regs),.debugger_flags(flags),.retired(retired),.mode(mode),.result_written(),.result(),.display());
endmodule
