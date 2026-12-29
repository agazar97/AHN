// Bundled line snapshot: payload stable for 800 pixel clocks, source toggle
// is synchronized, then captured after one extra system-clock cycle.
// No clock-domain crossing of live x/y counter bits. Pixel reset invalidates
// the link; it rearms on the next synchronized available interval.
module ahn8_video_line_cdc(
 input wire pixel_clk,pixel_rst,
 input wire [9:0] x,y,
 input wire sys_clk,sys_rst,
 output reg line_event,
 output reg [9:0] sys_line
);
 reg [9:0] line_payload=0;
 reg line_toggle=0;
 wire source_up=!pixel_rst;
 always @(posedge pixel_clk)begin
  if(pixel_rst)begin line_payload<=0;line_toggle<=0;end
  else if(x==10'd799)begin
   line_payload<=(y==10'd524)?10'd0:y+1'b1;
   line_toggle<=!line_toggle;
  end
 end
 (* async_reg="true" *) reg [1:0] toggle_sync=0,up_sync=0;
 reg seen=0,settle=0,armed=0;
 always @(posedge sys_clk)begin
  if(sys_rst)begin
   toggle_sync<=0;up_sync<=0;seen<=0;settle<=0;armed<=0;line_event<=0;sys_line<=0;
  end else begin
   toggle_sync<={toggle_sync[0],line_toggle};
   up_sync<={up_sync[0],source_up};
   line_event<=0;
   if(!up_sync[1])begin seen<=toggle_sync[1];armed<=0;settle<=0;sys_line<=0;end
   else if(!armed)begin seen<=toggle_sync[1];armed<=1;settle<=0;end
   else if(settle)begin
    sys_line<=line_payload;line_event<=1;seen<=toggle_sync[1];settle<=0;
   end else if(toggle_sync[1]!=seen)settle<=1;
  end
 end
endmodule
