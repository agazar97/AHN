// Expose both channel interfaces and the system side of the mailbox.
// As on the physical top, omit diagnostic counters and fix ip_ready high.
module map_memory(
 input wire s_clk,s_rst,m_clk,m_rst,phy_lock_ok,lock_ok,
 input wire [1:0] ip_calib,ip_rd_valid,
 input wire [31:0] ip_rd0,ip_rd1,
 output wire [1:0] ip_cmd_en,
 output wire ip_write,output wire [20:0] ip_addr,
 output wire [31:0] ip_wdata,output wire [3:0] ip_mask,
 input wire s_valid,s_write,s_line,input wire [22:0] s_addr,input wire [7:0] s_wdata,
 output wire s_ready,s_initialized,s_rsp_valid,s_rsp_error,s_fault,s_busy,
 output wire [127:0] s_rsp_data
);
 wire m_valid,m_write,m_line,m_ready,m_rsp_valid,m_rsp_error,mem_init,mem_fault;
 wire [22:0] m_addr;
 wire [7:0] m_wdata;
 wire [127:0] m_rsp_data;
 ahn8_mem_cdc #(.RAW_LINE(1),.DIRECT_LINE(1)) mailbox(
  .s_clk(s_clk),.s_rst(s_rst),.m_clk(m_clk),.m_rst(m_rst),.phy_lock_ok(phy_lock_ok),
  .m_initialized(mem_init),.m_fault(mem_fault),.s_valid(s_valid),.s_write(s_write),.s_line(s_line),
  .s_addr(s_addr),.s_wdata(s_wdata),.s_ready(s_ready),.s_initialized(s_initialized),
  .s_rsp_valid(s_rsp_valid),.s_rsp_error(s_rsp_error),.s_rsp_data(s_rsp_data),.s_fault(s_fault),.s_busy(s_busy),
  .m_valid(m_valid),.m_write(m_write),.m_line(m_line),.m_addr(m_addr),.m_wdata(m_wdata),
  .m_ready(m_ready),.m_rsp_valid(m_rsp_valid),.m_rsp_error(m_rsp_error),.m_rsp_data(m_rsp_data));
 ahn8_psram_engine #(.RAW_LINE(1)) engine(.clk(m_clk),.rst(m_rst),.lock_ok(lock_ok),
  .ip_calib(ip_calib),.ip_ready(2'b11),.ip_rd_valid(ip_rd_valid),.ip_rd0(ip_rd0),.ip_rd1(ip_rd1),
  .ip_cmd_en(ip_cmd_en),.ip_write(ip_write),.ip_addr(ip_addr),.ip_wdata(ip_wdata),.ip_mask(ip_mask),
  .req_valid(m_valid),.req_write(m_write),.req_line(m_line),.req_addr(m_addr),.req_wdata(m_wdata),
  .req_ready(m_ready),.rsp_valid(m_rsp_valid),.rsp_data(m_rsp_data),.rsp_error(m_rsp_error),
  .initialized(mem_init),.fault(mem_fault),.fault_code(),.fault_addr(),.phase());
endmodule
