// Production-target wrapper for standalone Tang Nano 9K. Requires two vendor IPs.
// Configure plain HS dual-channel, not legacy HS 2CH V2 unless its clk_d is provided.
// Uncomment the following for an IP template with command-ready outputs:
// `define AHN8_HAS_CMD_RDY
// Uncomment only when the generated PSRAM template contains clk_d and PLL clkoutd:
// `define AHN8_HAS_CLK_D
module ahn8_tang9k_psram_top(
 input wire clk_27m,button_n,
 output wire [5:0] led_n,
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
 always @(posedge clk_27m)if(!(&por))por<=por+1'b1;
 wire sys_rst=!(&por);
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
 ahn8_f03_core core(.dbg_reg_prepare(1'b0),.dbg_reg_write(1'b0),.debugger_reset_start(1'b0),.debugger_bank(),.debugger_overlay(),.debugger_hold(1'b0),.debugger_halted(),.debugger_step_start(1'b0),.debugger_step_ready(),.debugger_step_result(),.debugger_registers(),.debugger_flags(),.sys_clk(clk_27m),.sys_rst(sys_rst),.mem_clk(mem_clk),.mem_rst(mem_rst),
  .phy_lock_ok(phy_enable),.mem_lock_ok(!mem_rst),.button_n(button_n),
  .raster_event(1'b0),.raster_line(10'b0),.vdp_irq(),.sprite_overflow(1'b0),.pattern_addr(12'b0),.pattern_data(),.oam_addr(9'b0),.oam_data(),
  .ip_calib(calib),.ip_ready(ready),.ip_rd_valid(rd_valid),.ip_rd0(rd0),.ip_rd1(rd1),
  .ip_cmd_en(cmd_en),.ip_write(write),.ip_addr(addr),.ip_wdata(wdata),.ip_mask(mask),
  .vdp_valid(1'b0),.vdp_urgent(1'b0),.vdp_palette_index(8'b0),.vdp_control(),.vdp_palette_bank(),.vdp_scroll_x(),.vdp_scroll_y(),.vdp_palette_rgb(),.vdp_addr(23'b0),.vdp_ready(),.vdp_rsp_valid(),
  .dbg_valid(1'b0),.dbg_write(1'b0),.dbg_addr(23'b0),.dbg_wdata(8'b0),
  .dbg_rdata(),.debugger_mem_allowed(),.dbg_ready(),.dbg_rsp_valid(),.client_rsp_error(),.client_rsp_data(),
  .initialized(),.fault(),.guest_reset(),.mem_fault_code(),.mem_fault_addr(),.mem_phase(),
  .pc(),.sp(),.retired(),.mode(),.result_written(),.result(),.display(display));
 assign led_n=~display;
endmodule
