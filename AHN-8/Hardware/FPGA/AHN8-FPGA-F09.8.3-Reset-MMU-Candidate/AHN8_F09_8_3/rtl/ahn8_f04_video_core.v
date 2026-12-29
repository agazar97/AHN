// F.0.4.0: independent color-bar, gradient and checkerboard video proof.
// All graphics are generated locally, not from VRAM. Next stage replaces
// RGB generator with the VDP scanout. Logical pixels are 2x2 physical pixels.
module ahn8_f04_video_core #(parameter USE_RENDERER=0, RGB444=0)(
 input wire pixel_clk,rst,
 input wire [23:0] render_rgb,
 output reg [9:0] x,y,
 output wire de,hsync,vsync,
 output reg [23:0] rgb,
 output wire [9:0] tmds_blue,tmds_green,tmds_red
);
 always @(posedge pixel_clk)begin
  if(rst)begin x<=0;y<=0;end
  else if(x==10'd799)begin
   x<=0;
   if(y==10'd524)y<=0;else y<=y+1'b1;
  end else x<=x+1'b1;
 end
 assign de=(x<640)&&(y<480);
 assign hsync=!((x>=656)&&(x<752));
 assign vsync=!((y>=490)&&(y<492));
 wire [8:0] lx=x[9:1];
 wire [7:0] ly=y[8:1];
 always @* begin
  rgb=24'h000000;
  if(USE_RENDERER)rgb=render_rgb;
  else if(de)begin
   if(lx==0||lx==319||ly==0||ly==239)rgb=24'hFFFFFF;
   else if(ly<120)begin
    if(lx<40)rgb=24'hFFFFFF;
    else if(lx<80)rgb=24'hFFFF00;
    else if(lx<120)rgb=24'h00FFFF;
    else if(lx<160)rgb=24'h00FF00;
    else if(lx<200)rgb=24'hFF00FF;
    else if(lx<240)rgb=24'hFF0000;
    else if(lx<280)rgb=24'h0000FF;
    else rgb=24'h000000;
   end else if(ly<200)rgb={lx[7:0],ly,lx[7:0]^ly};
   else rgb=(lx[3]^ly[3])?24'hFFFFFF:24'h000000;
  end
 end
 // Render line RAM is registered: delay control by one pixel clock as well.
 reg de_d,hsync_d,vsync_d;
 always @(posedge pixel_clk)begin
  if(rst)begin de_d<=0;hsync_d<=1;vsync_d<=1;end
  else begin de_d<=de;hsync_d<=hsync;vsync_d<=vsync;end
 end
 wire enc_de=USE_RENDERER?de_d:de;
 wire enc_hs=USE_RENDERER?hsync_d:hsync;
 wire enc_vs=USE_RENDERER?vsync_d:vsync;
 // Control and RGB are sampled simultaneously by the encoders.
 ahn8_tmds_encoder #(.RGB444(RGB444)) b(.clk(pixel_clk),.rst(rst),.de(enc_de),.c0(enc_hs),.c1(enc_vs),.data(rgb[7:0]),.symbol(tmds_blue));
 ahn8_tmds_encoder #(.RGB444(RGB444)) g(.clk(pixel_clk),.rst(rst),.de(enc_de),.c0(1'b0),.c1(1'b0),.data(rgb[15:8]),.symbol(tmds_green));
 ahn8_tmds_encoder #(.RGB444(RGB444)) r(.clk(pixel_clk),.rst(rst),.de(enc_de),.c0(1'b0),.c1(1'b0),.data(rgb[23:16]),.symbol(tmds_red));
endmodule
