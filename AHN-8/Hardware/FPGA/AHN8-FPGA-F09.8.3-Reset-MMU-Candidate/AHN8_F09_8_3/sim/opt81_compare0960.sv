// Both copies see identical clocks, requests, errors and PSRAM beats.
module opt81_compare(
 input wire s_clk,s_rst,m_clk,m_rst,phy_lock_ok,lock_ok,
 input wire [1:0] ip_calib,ip_rd_valid,ip_ready,
 input wire [31:0] ip_rd0,ip_rd1,
 output wire [1:0] ip_cmd_en,output wire ip_write,
 output wire [20:0] ip_addr,output wire [31:0] ip_wdata,output wire [3:0] ip_mask,
 input wire s_valid,s_write,s_line,input wire [22:0] s_addr,input wire [7:0] s_wdata,
 output wire s_ready,s_initialized,s_rsp_valid,s_rsp_error,s_fault,s_busy,
 output wire [127:0] s_rsp_data,
 input wire pix,rst_pix,de,c0,c1,input wire [3:0] color,
 output wire [5:0] disparity,output wire video_diff,
 input wire clk,rst,sample_tick,write_commit,input wire [7:0] addr,wdata,
 output wire [7:0] rdata,gold_data,
 output wire ready,initialized,sample_valid,output wire audio_diff,mem_diff
);
 wire [1:0] old_en;
 wire old_write,old_ready,old_init,old_valid,old_error,old_fault,old_busy;
 wire [20:0] old_addr;
 wire [31:0] old_wdata;
 wire [3:0] old_mask;
 wire [127:0] old_data;
 map_memory dut(.*);
 old_map_memory refmem(.ip_cmd_en(old_en),.ip_write(old_write),.ip_addr(old_addr),
  .ip_wdata(old_wdata),.ip_mask(old_mask),.s_ready(old_ready),.s_initialized(old_init),
  .s_rsp_valid(old_valid),.s_rsp_error(old_error),.s_fault(old_fault),.s_busy(old_busy),
  .s_rsp_data(old_data),.*);
 assign mem_diff=({ip_cmd_en,ip_write,ip_addr,ip_wdata,ip_mask,s_ready,s_initialized,
  s_rsp_valid,s_rsp_error,s_fault,s_busy,s_rsp_data} !==
  {old_en,old_write,old_addr,old_wdata,old_mask,old_ready,old_init,
  old_valid,old_error,old_fault,old_busy,old_data});
 wire [9:0] sym,old_sym;
 ahn8_tmds_encoder #(.RGB444(1)) vid(.clk(pix),.rst(rst_pix),.data({color,color}),.symbol(sym),.*);
 old_ahn8_tmds_encoder refvid(.clk(pix),.rst(rst_pix),.data({color,color}),.symbol(old_sym),.*);
 assign disparity=refvid.disparity;
 assign video_diff=(sym!==old_sym) || ({vid.compact.half_rd[3],vid.compact.half_rd,1'b0}!==disparity);
 wire [15:0] left,right,ol,orr;
 wire rd,init,sv;
 ahn8_apu_f050 apu(.*);
 old_ahn8_apu_f050 refapu(.ready(rd),.initialized(init),.sample_valid(sv),
  .left(ol),.right(orr),.rdata(gold_data),.*);
 // At each externally visible idle boundary, all persistent voice and
 // parameter words must match the routed F09.5.1c reference. Internal
 // RAM writes may move within a render, but no partial write can escape.
 integer word_index;
 reg snapshot_diff;
 always @* begin
  snapshot_diff=0;
  if(ready && rd)
   for(word_index=0; word_index<256; word_index=word_index+1)
    if((apu.voice_ram[word_index] !== refapu.voice_ram[word_index]) ||
       (apu.parameters[word_index] !== refapu.parameters[word_index]))
     snapshot_diff=1;
 end
 assign audio_diff=snapshot_diff ||({ready,initialized,sample_valid,left,right,apu.state} !==
                    {rd,init,sv,ol,orr,refapu.state});
endmodule
