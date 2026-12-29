// One outstanding command/response across system and PSRAM user clocks.
// Bundled data is held until the round trip is complete; synchronized toggles
// plus two extra destination settling cycles precede capture. Both resets MUST
// be asserted at cold start. Warm reset is drained and does not reset mailbox.
module ahn8_mem_cdc #(
 parameter integer INIT_TIMEOUT=270000000, // 10 seconds at 27 MHz
 parameter integer REQ_TIMEOUT=270000, // 10 ms
 parameter RAW_LINE=0, // pair with the engine setting in ahn8_f03_core
 parameter DIRECT_LINE=0 // only with stable registered engine cache and RAW_LINE
)(
 input wire s_clk,s_rst,m_clk,m_rst,
 input wire phy_lock_ok, // reference-domain qualified / sticky loss handled at source
 input wire m_initialized,m_fault,
 input wire s_valid,s_write,s_line,
 input wire [22:0] s_addr,
 input wire [7:0] s_wdata,
 output wire s_ready,s_initialized,
 output reg s_rsp_valid,s_rsp_error,
 output reg [127:0] s_rsp_data,
 output reg s_fault,
 output wire s_busy,
 output wire m_valid,m_write,m_line,
 output wire [22:0] m_addr,
 output wire [7:0] m_wdata,
 input wire m_ready,m_rsp_valid,m_rsp_error,
 input wire [127:0] m_rsp_data
);
 reg [32:0] request_payload;
 reg request_toggle;
 reg [128:0] response_payload;
 // In direct mode the engine's cache register is the bundled-data launch
 // register. The engine cannot accept another request until this mailbox
 // completes its synchronized round trip. Capture still occurs in s_clk.
 reg response_zero;
 wire [127:0] response_data=DIRECT_LINE ? m_rsp_data : response_payload[127:0];
 reg response_toggle;
 (* async_reg="true" *) reg [1:0] req_sync, rsp_sync, init_sync, fault_sync;
 reg request_active;
 reg [1:0] response_settle;
 reg [31:0] watchdog;
 reg init_seen;
 assign s_initialized=init_sync[1]&&!s_fault&&phy_lock_ok;
 assign s_ready=s_initialized&&init_seen&&!request_active&&!s_rst;
 assign s_busy=request_active;
 wire [32:0] incoming={s_write,s_line,s_addr,s_wdata};
 wire fault_now=fault_sync[1]||(init_seen&&(!init_sync[1]||!phy_lock_ok))||
       (!init_seen&&watchdog>=INIT_TIMEOUT-1)||(request_active&&watchdog>=REQ_TIMEOUT-1);
 // A single reset/enable cone controls all 128 destination registers.
 // The same fault priority and result lifetime as the original mailbox.
 wire data_capture=!s_rst&&!s_fault&&!fault_now&&init_seen&&request_active&&response_settle==2;
 (* keep="true" *) wire data_clear=s_rst||s_fault||(fault_now&&request_active)||
                          (DIRECT_LINE&&data_capture&&response_zero);
 always @(posedge s_clk)begin
  if(data_clear)s_rsp_data<=128'b0;
  else if(data_capture)s_rsp_data<=response_data;
 end
 always @(posedge s_clk)begin
  if(s_rst)begin
   request_payload<=0;request_toggle<=0;rsp_sync<=0;init_sync<=0;fault_sync<=0;
   request_active<=0;response_settle<=0;watchdog<=0;init_seen<=0;s_fault<=0;
   s_rsp_valid<=0;s_rsp_error<=0;
  end else begin
   rsp_sync<={rsp_sync[0],response_toggle};init_sync<={init_sync[0],m_initialized};fault_sync<={fault_sync[0],m_fault};
   s_rsp_valid<=0;s_rsp_error<=0;
   // Keep the last completion through the arbiter delivery cycle, even
   // when a fault is detected on that same edge. Clear on the following
   // edge when the arbiter sees s_fault, including faults before s_ready.
   if(!s_fault)begin
    if(fault_now)begin
     s_fault<=1;
     if(request_active)begin s_rsp_valid<=1;s_rsp_error<=1;end
     request_active<=0;response_settle<=0;
    end else if(!init_seen)begin
     if(s_initialized)begin init_seen<=1;watchdog<=0;end
     else watchdog<=watchdog+1'b1;
    end else if(request_active)begin
     watchdog<=watchdog+1'b1;
     if(response_settle==2)begin
      s_rsp_error<=response_payload[128];s_rsp_valid<=1;
      request_active<=0;response_settle<=0;watchdog<=0;
     end else if(response_settle==1)response_settle<=2;
     else if(rsp_sync[1]==request_toggle)response_settle<=1;
    end else if(s_valid&&s_ready)begin
     request_payload<=incoming;request_toggle<=~request_toggle;request_active<=1;watchdog<=0;
    end
   end
  end
 end
 reg mem_seen,pending,waiting;
 reg [1:0] capture_settle;
 reg [32:0] command;
 assign {m_write,m_line,m_addr,m_wdata}=command;
 assign m_valid=pending&&!m_rst;
 // F08.1.0: the memory-side data register is still the CDC launch point.
 // Its synchronous clear substitutes for 128 individual data masks.
 // command holds the accepted request through completion, including
 // responses in the accept cycle. A failed line may be only partly filled.
 wire returning=m_rsp_valid&&(waiting||(pending&&m_ready));
 (* keep="true" *) wire clear_line=m_rst || (RAW_LINE && returning && (m_write||m_rsp_error));
 generate if(!DIRECT_LINE)begin: buffered_response
  always @(posedge m_clk)begin
   if(clear_line)response_payload[127:0]<=128'b0;
   else if(returning)response_payload[127:0]<=m_rsp_data;
  end
 end else begin: direct_response
  always @(posedge m_clk)begin
   if(m_rst)response_zero<=1;
   else if(returning)response_zero<=m_write||m_rsp_error;
  end
 end endgenerate
 always @(posedge m_clk)begin
  if(m_rst)begin
   req_sync<=0;mem_seen<=0;capture_settle<=0;pending<=0;waiting<=0;command<=0;
   response_payload[128]<=0;response_toggle<=0;
  end else begin
   req_sync<={req_sync[0],request_toggle};
   if(!pending&&!waiting)begin
    if(capture_settle==2)begin
     command<=request_payload;mem_seen<=req_sync[1];pending<=1;capture_settle<=0;
    end else if(capture_settle==1)capture_settle<=2;
    else if(req_sync[1]!=mem_seen)capture_settle<=1;
   end
   if(pending&&m_ready)begin pending<=0;waiting<=1;end
   if(returning)begin
    response_payload[128]<=m_rsp_error;response_toggle<=mem_seen;
    waiting<=0;pending<=0;
   end
  end
 end
endmodule
