// AHN-8 shared 8/16-bit ALU. Subtraction C means borrow, not no-borrow.
// Inputs x,y already selected by CPU; unary arithmetic supplies y=1 here.
module ahn8_alu(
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

// Packed variant used by F09.7.6 CPU; legacy ALU above remains unchanged.
// AHN-8 shared 8/16-bit ALU. Subtraction C means borrow, not no-borrow.
// Inputs x,y already selected by CPU; unary arithmetic supplies y=1 here.
module ahn8_alu_packed(
 input wire [7:0] op,
 input wire [15:0] x,y,
 input wire [4:0] flags_in,
 input wire [15:0] relative_base,delta,
 input wire [7:0] lo,
 output wire [15:0] relative_address,int_vector,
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
 // Low lane: (2*ax+1)+(2*(ay^submask)+cin); 18 bits,
 // sum[16:0] = bits [17:1]. No carry can escape bit 17.
 // Relative address lane [33:18], bit 34 absorbs carry.
 // F09.7.7a: software INT vector in lane [50:35].
 // No ALU DSP output drives the memory request address directly.
 wire [15:0] ay_adjusted=ay^{16{sub}};
 wire cin_adjusted=carry_in^sub;
 wire [53:0] dsp_a={3'b0,7'b0,lo,1'b0,1'b0,relative_base,1'b0,ax,1'b1};
 wire [53:0] dsp_b={3'b0,16'd6,1'b0,delta,1'b0,ay_adjusted,cin_adjusted};
 wire [53:0] dsp_y;
 ahn8_cpu_dsp_add54 datapath_dsp(.a(dsp_a),.b(dsp_b),.y(dsp_y));
 wire [16:0] sum=dsp_y[17:1];
 assign relative_address=dsp_y[33:18];
 assign int_vector=dsp_y[50:35];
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

// F09.7.7a: simple fetch, word-memory address and stack-step sums.
// Low lane [15:0], bit 16 guard; middle [32:17], bit 33 guard;
// upper [49:34] holds the stack step; bit 50 absorbs carry.
// Independent of opcode decode and the register-file read muxes.
module ahn8_cpu_address_dsp(
 input wire [15:0] pc,address,sp,stack_delta,
 input wire mem_hi,
 output wire [15:0] next_pc,bus_address,stack_step
);
 wire [53:0] dsp_a={3'b0,1'b0,sp,1'b0,address,1'b0,pc};
 wire [53:0] dsp_b={3'b0,1'b0,stack_delta,16'b0,mem_hi,16'b0,1'b1};
 wire [53:0] dsp_y;
 ahn8_cpu_dsp_add54 address_dsp(.a(dsp_a),.b(dsp_b),.y(dsp_y));
 assign next_pc=dsp_y[15:0];
 assign bus_address=dsp_y[32:17];
 assign stack_step=dsp_y[49:34];
endmodule

// Same hard-ALU configuration as the routed F09.7.5 APU.
module ahn8_cpu_dsp_add54(input wire [53:0] a,b,output wire [53:0] y);
`ifdef VERILATOR
 assign y=a+b;
`elsif AHN8_DSP_BEHAVIORAL
 assign y=a+b;
`else
 ALU54D dsp(
  .A(a),.B(b),.CASI(55'b0),.ASIGN(1'b0),.BSIGN(1'b0),
  .ACCLOAD(1'b0),.CE(1'b1),.CLK(1'b0),.RESET(1'b0),
  .DOUT(y),.CASO()
 );
 defparam dsp.AREG=1'b0;
 defparam dsp.BREG=1'b0;
 defparam dsp.ASIGN_REG=1'b0;
 defparam dsp.BSIGN_REG=1'b0;
 defparam dsp.ACCLOAD_REG=1'b0;
 defparam dsp.OUT_REG=1'b0;
 defparam dsp.B_ADD_SUB=1'b0;
 defparam dsp.C_ADD_SUB=1'b0;
`endif
endmodule
