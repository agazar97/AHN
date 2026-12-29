// Same RGB444 expansion as the line RAM, all three encoders and timing.
module map_video(input wire pixel_clk,rst,input wire [11:0] color,
 output wire [9:0] x,y,tmds_blue,tmds_green,tmds_red);
 wire [23:0] rgb={{2{color[11:8]}},{2{color[7:4]}},{2{color[3:0]}}};
 ahn8_f04_video_core #(.USE_RENDERER(1),.RGB444(1)) video(
 .pixel_clk(pixel_clk),.rst(rst),.render_rgb(rgb),.x(x),.y(y),
 .tmds_blue(tmds_blue),.tmds_green(tmds_green),.tmds_red(tmds_red));
endmodule
