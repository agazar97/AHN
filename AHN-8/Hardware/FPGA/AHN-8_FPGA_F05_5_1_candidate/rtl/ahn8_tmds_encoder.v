// DVI/TMDS 8-bit data to 10-bit symbol. Registered output, LSB serialized first.
module ahn8_tmds_encoder(
 input wire clk,rst,de,c0,c1,
 input wire [7:0] data,
 output reg [9:0] symbol
);
 reg [8:0] qm;
 reg [3:0] ndata,nqm;
 reg signed [5:0] disparity;
 reg signed [5:0] balance;
 reg xnor_mode;
 integer i;
 always @* begin
  ndata=0;
  for(i=0;i<8;i=i+1) ndata=ndata+{3'b0,data[i]};
  xnor_mode=(ndata>4)||((ndata==4)&&!data[0]);
  qm[0]=data[0];
  for(i=1;i<8;i=i+1) qm[i]=qm[i-1]^data[i]^xnor_mode;
  qm[8]=!xnor_mode;
  nqm=0;
  for(i=0;i<8;i=i+1) nqm=nqm+{3'b0,qm[i]};
  balance=$signed({1'b0,nqm,1'b0})-6'sd8;
 end
 always @(posedge clk) begin
  if(rst||!de)begin
   disparity<=0;
   if(rst) symbol<=10'b1101010100;
   else case({c1,c0})
    2'b00:symbol<=10'b1101010100;
    2'b01:symbol<=10'b0010101011;
    2'b10:symbol<=10'b0101010100;
    2'b11:symbol<=10'b1010101011;
   endcase
  end else if(disparity==0||balance==0)begin
   symbol<={~qm[8],qm[8],qm[8]?qm[7:0]:~qm[7:0]};
   disparity<=disparity+(qm[8]?balance:-balance);
  end else if((disparity>0)==(balance>0))begin
   symbol<={1'b1,qm[8],~qm[7:0]};
   disparity<=disparity-balance+(qm[8]?6'sd2:6'sd0);
  end else begin
   symbol<={1'b0,qm[8],qm[7:0]};
   disparity<=disparity+balance-(qm[8]?6'sd0:6'sd2);
  end
 end
endmodule
