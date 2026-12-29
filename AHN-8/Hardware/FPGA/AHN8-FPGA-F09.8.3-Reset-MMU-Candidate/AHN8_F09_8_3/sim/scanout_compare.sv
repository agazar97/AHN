module scanout_compare(
 input wire sys_clk,sys_rst,enabled,raster_event,input wire [9:0] raster_line,
 input wire [2:0] control,input wire [3:0] palette_bank,
 input wire [8:0] scroll_x,scroll_y,
 input wire [11:0] palette_rgb,input wire [31:0] pattern_data,input wire [7:0] oam_data,
 input wire req_ready,rsp_valid,rsp_error,input wire [127:0] rsp_data,
 output wire [7:0] palette_index,output wire [11:0] pattern_addr,output wire [8:0] oam_addr,
 output wire req_valid,output wire [22:0] req_addr,output wire busy,mismatch,emit_pixel,
 output wire [15:0] lines_completed,lines_dropped,output wire [10:0] max_cycles);
 wire pixel_clk=sys_clk,pixel_rst=sys_rst;
 wire [9:0] x=0,y=0;
 wire sprite_overflow,urgent;
 wire [23:0] rgb;
 wire [7:0] pal;
 wire [11:0] pat;
 wire [8:0] oam;
 wire ov,valid,urg,active;
 wire [22:0] addr;
 wire [23:0] color;
 wire [15:0] done,drops;
 wire [10:0] peak;
 ahn8_vdp_bitmap_scanout dut(.*);
 scanout_reference_f0617 gold(.palette_index(pal),.pattern_addr(pat),.oam_addr(oam),
  .sprite_overflow(ov),.req_valid(valid),.req_addr(addr),.urgent(urg),.rgb(color),
  .lines_completed(done),.lines_dropped(drops),.max_cycles(peak),.busy(active),.*);
 assign emit_pixel=dut.write_pending;
 // Only addresses that feed consumed synchronous RAM reads are significant.
 assign mismatch=({dut.state,oam_addr,sprite_overflow,req_valid,urgent,busy,lines_completed,
    lines_dropped,max_cycles,dut.bg_pending,dut.write_pending,dut.publish_toggle,dut.publish_tag,
    dut.overlay_we} !== {gold.state,oam,ov,valid,urg,active,done,drops,peak,gold.bg_pending,
    gold.write_pending,gold.publish_toggle,gold.publish_tag,gold.overlay_we}) ||
   (req_valid && req_addr!=addr) ||
   ((dut.state==dut.T_PATTERN || dut.state==dut.S_PAT) && pattern_addr!=pat) ||
   (dut.bg_pending && palette_index!=pal) ||
   (dut.write_pending && dut.write_addr!=gold.write_addr) ||
   (dut.overlay_we && {dut.overlay_wa,dut.overlay_wd}!={gold.overlay_wa,gold.overlay_wd});
endmodule
