// AHN-8 shared 8/16-bit ALU. Subtraction C means borrow, not no-borrow.
// Inputs x,y already selected by CPU; unary arithmetic supplies y=1 here.
module alu_reference_f0975(
 input wire [7:0] op,
 input wire [15:0] x,y,
 input wire [4:0] flags_in,
 output reg [15:0] result,
 output reg [4:0] flags_out,
 output wire word_op,
 output wire write_result
);
 wire word_ar=(op>=8'h40 && op<=8'h46);
 wire arithmetic=(op>=8'h30 && op<=8'h38)||word_ar;
 wire unary=(op==8'h34||op==8'h35||op==8'h44||op==8'h45);
 wire sub=(op==8'h32||op==8'h33||op==8'h35||op==8'h36||op==8'h38||
           op==8'h42||op==8'h43||op==8'h45||op==8'h46);
 wire carry_in=flags_in[1]&&(op==8'h31||op==8'h33||op==8'h41||op==8'h43);
 wire [15:0] ax=word_ar?x:{8'b0,x[7:0]};
 wire [15:0] ay=unary?16'd1:word_ar?y:{8'b0,y[7:0]};
 // One addition cone: x+Y+k or x+~Y+(1-k). 17th bit is no-borrow for either width.
 wire [16:0] sum={1'b0,ax}+{1'b0,(ay^{16{sub}})}+{16'b0,(carry_in^sub)};
 wire [15:0] ar_result=word_ar?sum[15:0]:{8'b0,sum[7:0]};
 wire carry_ar=unary?flags_in[1]:sub?~sum[16]:word_ar?sum[16]:sum[8];
 wire sx=word_ar?ax[15]:ax[7], sy=word_ar?ay[15]:ay[7], sr=word_ar?ar_result[15]:ar_result[7];
 wire overflow_ar=(sub?(sx^sy):!(sx^sy))&&(sx^sr);
 reg [7:0] lr;
 reg lc;
 assign word_op=word_ar;
 assign write_result=(op!=8'h36 && op!=8'h46 && op!=8'h57);
 always @* begin
  lr=0;lc=0;
  case(op)
   8'h50,8'h54,8'h57:lr=x[7:0]&y[7:0];
   8'h51,8'h55:lr=x[7:0]|y[7:0];
   8'h52,8'h56:lr=x[7:0]^y[7:0];
   8'h53:lr=~x[7:0];
   8'h60:begin lr={x[6:0],1'b0};lc=x[7];end
   8'h61:begin lr={1'b0,x[7:1]};lc=x[0];end
   8'h62:begin lr={x[7],x[7:1]};lc=x[0];end
   8'h63:begin lr={x[6:0],x[7]};lc=x[7];end
   8'h64:begin lr={x[0],x[7:1]};lc=x[0];end
   8'h65:begin lr={x[6:0],flags_in[1]};lc=x[7];end
   8'h66:begin lr={flags_in[1],x[7:1]};lc=x[0];end
   default:begin end
  endcase
  if(arithmetic)begin
   result=ar_result;
   flags_out={flags_in[4],overflow_ar,sr,carry_ar,(ar_result==0)};
  end else begin
   result={8'b0,lr};
   flags_out={flags_in[4],1'b0,lr[7],lc,(lr==0)};
  end
 end
endmodule
