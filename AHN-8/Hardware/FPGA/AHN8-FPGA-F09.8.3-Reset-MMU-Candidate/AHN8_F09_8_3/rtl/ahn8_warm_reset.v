// A warm reset is allowed only at CPU boundary, with no external memory
// command/response in flight. Holding the button inhibits CPU and later clients.
module ahn8_warm_reset(
 input wire clk,rst,button_n,initialized,fault,boundary,busy,remote_request,
 output wire debug_hold,quiesce,guest_reset
);
 (* async_reg="true" *) reg [1:0] button_sync;
 reg [1:0] state;
 localparam [1:0] IDLE=0,DRAIN=1,HOLD_RESET=2;
 assign debug_hold=state!=IDLE;
 assign quiesce=debug_hold;
 assign guest_reset=state==HOLD_RESET;
 always @(posedge clk)begin
  if(rst)begin button_sync<=2'b11;state<=IDLE;end
  else begin
   button_sync<={button_sync[0],button_n};
   case(state)
    IDLE:if((!button_sync[1]||remote_request)&&initialized&&!fault)state<=DRAIN;
    DRAIN:if(boundary&&!busy&&!fault)state<=HOLD_RESET;
    HOLD_RESET:if(button_sync[1])state<=IDLE;
    default:state<=IDLE;
   endcase
  end
 end
endmodule
