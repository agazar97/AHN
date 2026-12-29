// Write-through mirrors. Every successful physical PSRAM byte write (CPU or
// debug) updates the same address. Cold clear starts before PSRAM BIST ends.
// Pattern rows: four 4096x8 synchronous banks, one byte write, one row read.
module ahn8_vdp_local(
 input wire clk,rst,wr,input wire [22:0] addr,input wire [7:0] data,
 input wire [11:0] pattern_addr,output wire [31:0] pattern_data,
 input wire [8:0] oam_addr,output wire [7:0] oam_data,
 output wire initialized
);
 reg [12:0] clear_count;
 always @(posedge clk)if(rst)clear_count<=0;else if(!clear_count[12])clear_count<=clear_count+1'b1;
 assign initialized=clear_count[12];
 wire pattern_we=wr&&addr>=23'h019600&&addr<23'h01D600;
 // Base 9600 is not 16 KiB aligned.
 wire [13:0] pattern_offset=addr[13:0]-14'h1600;
 wire [11:0] wa=initialized?pattern_offset[13:2]:clear_count[11:0];
 // All bank/OAM writes on an edge have the same data, including cold clear.
 reg [7:0] forwarded;
 always @(posedge clk)forwarded<=initialized?data:8'b0;
 genvar n;
 generate for(n=0;n<4;n=n+1)begin: bank
  reg [7:0] mem[0:4095];reg [7:0] q;
  wire we=!initialized||(pattern_we&&pattern_offset[1:0]==n);
  wire [7:0] wd=initialized?data:8'b0;
  always @(posedge clk)begin
   if(we)mem[wa]<=wd;
   // Avoid physical read/write collision. Write-forward data after the edge.
   if(!(we&&wa==pattern_addr))q<=mem[pattern_addr];
  end
  reg f;
  always @(posedge clk)f<=we&&wa==pattern_addr;
  assign pattern_data[n*8+:8]=f?forwarded:q;
 end endgenerate
 reg [7:0] oam[0:511];
 wire oam_we=(!initialized&&clear_count<512)||(wr&&addr>=23'h01F600&&addr<23'h01F800);
 wire [8:0] oa=initialized?addr[8:0]:clear_count[8:0];
 wire [7:0] od=initialized?data:8'b0;
 reg oq_forward;reg [7:0] oq;
 assign oam_data=oq_forward?forwarded:oq;
 always @(posedge clk)begin
  if(oam_we)oam[oa]<=od;
  if(!(oam_we&&oa==oam_addr))oq<=oam[oam_addr];
  oq_forward<=oam_we&&oa==oam_addr;
  // OAM read collision is prevented; forwarded through registered output
  // below by explicit separate hold/read path.
 end
 // OAM writes are serialized with sprite selection by reserving nothing:
 // a write during a read is visible through this registered forwarding.
endmodule
