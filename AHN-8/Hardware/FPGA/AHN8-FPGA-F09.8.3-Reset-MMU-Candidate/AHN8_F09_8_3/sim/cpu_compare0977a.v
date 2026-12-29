module cpu_compare0977a(
 input wire clk,rst,cpu_slot,nmi_edge,irq,debug_hold,rsp_ready,
 input wire [7:0] rsp_rdata,
 input wire dbg_reg_prepare,dbg_reg_write,
 input wire [3:0] dbg_reg_index,input wire [15:0] dbg_reg_value,
 output wire mismatch,commit,req_write,req_valid,req_fetch,event_valid,boundary,
 output wire [15:0] req_addr,pc,sp,event_start,
 output wire [7:0] req_wdata,
 output wire [2:0] event_kind, output wire [1:0] event_error,
 output wire nmi_active,output wire [31:0] nested_depth);
 wire [31:0] raw; wire [2:0] len; wire [4:0] flags; wire [1:0] mode;
 wire [63:0] regs,retired; wire pending,overflow;
 wire ov,ow,ofetch,oc,oe,opending,oactive,ooverflow,ob;
 wire [15:0] oa,ostart,opc,osp; wire [7:0] od;
 wire [2:0] ok,olen; wire [31:0] oraw,odepth;
 wire [1:0] oerr,omode; wire [4:0] oflags; wire [63:0] oregs,oret;
 ahn8_cpu dut(clk,rst,cpu_slot,nmi_edge,irq,debug_hold,
  req_valid,req_write,req_fetch,req_addr,req_wdata,rsp_ready,rsp_rdata,commit,
  event_valid,event_kind,event_start,raw,len,event_error,pc,sp,flags,mode,regs,
  pending,nmi_active,nested_depth,overflow,retired,boundary,dbg_reg_prepare,dbg_reg_write,dbg_reg_index,dbg_reg_value);
 cpu_reference_f0977 gold(clk,rst,cpu_slot,nmi_edge,irq,debug_hold,
  ov,ow,ofetch,oa,od,rsp_ready,rsp_rdata,oc,oe,ok,ostart,oraw,olen,oerr,opc,osp,
  oflags,omode,oregs,opending,oactive,odepth,ooverflow,oret,ob,dbg_reg_prepare,dbg_reg_write,dbg_reg_index,dbg_reg_value);
 assign mismatch={req_valid,req_write,req_fetch,req_addr,req_wdata,commit,
  event_valid,event_kind,event_start,raw,len,event_error,pc,sp,flags,mode,regs,
  pending,nmi_active,nested_depth,overflow,retired,boundary} !==
  {ov,ow,ofetch,oa,od,oc,oe,ok,ostart,oraw,olen,oerr,opc,osp,oflags,omode,
   oregs,opending,oactive,odepth,ooverflow,oret,ob};
endmodule
