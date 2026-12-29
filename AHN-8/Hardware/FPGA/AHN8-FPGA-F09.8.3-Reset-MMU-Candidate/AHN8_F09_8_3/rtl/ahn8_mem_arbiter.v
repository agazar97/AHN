// 3 requesters, one outstanding backend transaction. Round robin at completed
// transaction boundaries; in F.0.4 VDP gets deadline-aware scheduling.
// Ports: CPU and debug byte reads/writes; VDP aligned 16-byte line reads.
module ahn8_mem_arbiter(
 input wire clk,rst,enabled,backend_fault,
 input wire vdp_urgent,
 input wire [2:0] valid,
 input wire [2:0] write,line,
 input wire [68:0] addr, // requester 0 is bits 22:0
 input wire [23:0] wdata,
 output reg [2:0] ready,
 output reg [2:0] rsp_valid,
 output reg rsp_error,
 output wire [127:0] rsp_data,
 output wire busy,
 output wire b_valid,
 output reg b_write,b_line,
 output reg [22:0] b_addr,
 output reg [7:0] b_wdata,
 input wire b_ready,b_rsp_valid,b_rsp_error,
 input wire [127:0] b_rsp_data
);
 localparam [1:0] IDLE=0,SEND=1,WAIT=2;
 reg [1:0] state,owner,turn;
 reg [1:0] selected;
 reg found;
 // Backend contract: the system-clock mailbox holds data through the
 // cycle after b_rsp_valid. No new completion can overwrite that slot.
 // The mailbox also clears data on the edge that retires a sticky fault.
 // Only sample with rsp_valid. Ownership and valid remain registered.
 assign rsp_data=b_rsp_data;
 assign busy=state!=IDLE;
 assign b_valid=(state==SEND)&&!backend_fault;
 always @*begin
  found=1;selected=0;
  // Tile scanout reserves the request slot across short address-generation
  // gaps, avoiding a CPU/debug transaction between consecutive tile reads.
  // Already accepted transactions always finish normally.
  if(vdp_urgent)begin selected=1;found=valid[1];end
  else case(turn)
   0:if(valid[0])selected=0;else if(valid[1])selected=1;else if(valid[2])selected=2;else found=0;
   1:if(valid[1])selected=1;else if(valid[2])selected=2;else if(valid[0])selected=0;else found=0;
   default:if(valid[2])selected=2;else if(valid[0])selected=0;else if(valid[1])selected=1;else found=0;
  endcase
  ready=0;
  if(state==IDLE&&enabled&&!backend_fault&&found)ready[selected]=1;
 end
 always @(posedge clk)begin
  if(rst)begin
   state<=IDLE;owner<=0;turn<=0;b_write<=0;b_line<=0;b_addr<=0;b_wdata<=0;
   rsp_valid<=0;rsp_error<=0;
  end else begin
   rsp_valid<=0;rsp_error<=0;
   if(state!=IDLE&&backend_fault)begin
    rsp_valid[owner]<=1;rsp_error<=1;state<=IDLE;
   end else case(state)
    IDLE:if(|ready)begin
     owner<=selected;b_write<=write[selected];b_line<=line[selected];
     b_addr<=addr[23*selected+:23];b_wdata<=wdata[8*selected+:8];state<=SEND;
     turn <= selected == 2'd2 ? 2'd0 : (selected == 2'd0 ? 2'd1 : 2'd2);
    end
    SEND:if(b_ready)begin
     if(b_rsp_valid)begin rsp_valid[owner]<=1;rsp_error<=b_rsp_error;state<=IDLE;end
     else state<=WAIT;
    end
    WAIT:if(b_rsp_valid)begin rsp_valid[owner]<=1;rsp_error<=b_rsp_error;state<=IDLE;end
    default:state<=IDLE;
   endcase
  end
 end
endmodule
