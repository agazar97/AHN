// DVI/TMDS 8-bit data to 10-bit symbol. Registered output, LSB serialized first.
module ahn8_tmds_encoder #(parameter RGB444=0)(
 input wire clk,rst,de,c0,c1,
 input wire [7:0] data,
 output reg [9:0] symbol
);
 // Only the bitmap/tile renderer guarantees each channel is {n,n}.
 // The generic 8-bit path stays available for the test card and other users.
 generate if(RGB444)begin: compact
  // One 4-input truth table. Fields are qm[8:0] and three {invert,
  // signed delta/2} pairs for negative, zero and positive disparity.
  // tools/build_tmds444.py computes the table and checks the range.
  reg [23:0] entry;
  reg signed [3:0] half_rd; // exact running disparity / 2, -4 through +4
  wire [4:0] action=half_rd[3] ? entry[14:10] :
                    (half_rd==0 ? entry[9:5] : entry[4:0]);
  wire [9:0] video_word={action[4],entry[23],entry[22:15]^{8{action[4]}}};
  always @* begin
   case(data[3:0])
    4'h0:entry=24'h80558c;
    4'h1:entry=24'h878000;
    4'h2:entry=24'h8f0000;
    4'h3:entry=24'h88cdce;
    4'h4:entry=24'h9e0000;
    4'h5:entry=24'h998000;
    4'h6:entry=24'h444a4d;
    4'h7:entry=24'h43c210;
    4'h8:entry=24'hbc0000;
    4'h9:entry=24'hbb885f;
    4'ha:entry=24'h664210;
    4'hb:entry=24'h61c210;
    4'hc:entry=24'h7707de;
    4'hd:entry=24'h70c210;
    4'he:entry=24'h784210;
    4'hf:entry=24'h7f8f9c;
   endcase
  end
  always @(posedge clk)begin
   if(rst||!de)begin
    half_rd<=0;
    if(rst)symbol<=10'b1101010100;
    else case({c1,c0})
     0:symbol<=10'b1101010100;
     1:symbol<=10'b0010101011;
     2:symbol<=10'b0101010100;
     3:symbol<=10'b1010101011;
    endcase
   end else begin
    symbol<=video_word;
    half_rd<=half_rd+$signed(action[3:0]);
   end
  end
 end else begin: full_color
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
 end endgenerate
endmodule
