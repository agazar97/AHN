// F.0.4.1 guest-visible VDP register file. VRAM is external PSRAM,
// addressed by the MMU at 0x010000 + pointer. DATA read/write increments
// only on CPU commit, so wait cycles cannot repeat side effects.
// Palette backing is synchronous RAM with an explicit cold-clear sweep.
module ahn8_vdp_mmio #(parameter [9:0] FRAME_LATCH_LINE=10'd0) (
 input wire clk,rst,cold_start,
 input wire [7:0] addr,wdata,
 input wire commit,write,
 input wire raster_event,sprite_overflow,
 input wire [9:0] raster_line,
 output reg [7:0] rdata,
 output reg [15:0] vram_pointer,
 output wire initialized,irq,
 input wire [7:0] renderer_palette_index, output wire [11:0] renderer_palette_rgb,
 output reg [2:0] active_control,
 output reg [8:0] active_scroll_x,active_scroll_y,
 output reg [3:0] active_bitmap_palette
);
 reg [2:0] control,pending,enable;
 reg [2:0] inc;
 reg [8:0] scroll_x,scroll_y,palette_pointer;
 reg [3:0] bitmap_palette;
 reg [7:0] compare;
 reg [9:0] line;
 reg [8:0] clear_addr=0;
 reg clear_busy=0,clear_done=0;
 reg [7:0] palette_low [0:255];
 reg [3:0] palette_high [0:255];
 wire [7:0] palette_q=palette_read_high?{4'b0,high_q}:low_q;
 wire palette_commit=commit&&write&&(addr==8'h12)&&!rst&&initialized;
 wire [8:0] palette_addr=clear_busy?clear_addr:palette_pointer;
 reg palette_read_high;
 reg [7:0] low_q; reg [3:0] high_q;
 // F04.2.0a: Normal (no-change) write mode on the CPU read/write
 // port, not read-before-write (unsupported DPB mode for this device).
 wire write_low=(clear_busy||palette_commit)&&!palette_addr[0];
 wire write_high=(clear_busy||palette_commit)&&palette_addr[0];
 wire [7:0] low_data=clear_busy?8'b0:wdata;
 wire [3:0] high_data=clear_busy?4'b0:wdata[3:0];
 // Avoid same-address dual-port read/write collisions altogether.
 // Forward the written byte on the renderer port for that cycle.
 // The unmodified half is still read normally. Both halves have
 // a one-clock read latency, including when a write is forwarded.
 wire low_collision=write_low&&(palette_addr[8:1]==renderer_palette_index);
 wire high_collision=write_high&&(palette_addr[8:1]==renderer_palette_index);
 reg [7:0] render_low_q,forward_low;
 reg [3:0] render_high_q,forward_high;
 reg forward_low_valid,forward_high_valid;
 assign renderer_palette_rgb={forward_high_valid?forward_high:render_high_q,
                             forward_low_valid?forward_low:render_low_q};
 assign initialized=clear_done&&!cold_start;
 assign irq=|(pending&enable);
 wire [15:0] increment=(inc==1)?16'd1:(inc==2)?16'd2:(inc==3)?16'd128:(inc==4)?16'd160:16'd0;
 wire [2:0] cleared=(commit&&write&&(addr==8'h02))?pending&~wdata[2:0]:pending;
 // A simultaneous new raster event takes precedence over W1C.
 wire [2:0] events={sprite_overflow,(raster_event&&raster_line<480&&!raster_line[0]&&raster_line[8:1]==compare),
                      (raster_event&&raster_line==480)};
 always @(posedge clk)begin
  if(cold_start)begin clear_addr<=0;clear_busy<=1;clear_done<=0;end
  else if(clear_busy)begin
   if(&clear_addr)begin clear_busy<=0;clear_done<=1;end
   else clear_addr<=clear_addr+1'b1;
  end
  // A CPU output byte holds while that RAM is written; the CPU never
  // consumes its palette read output during a write transaction.
  if(write_low)palette_low[palette_addr[8:1]]<=low_data;
  else low_q<=palette_low[palette_addr[8:1]];
  if(write_high)palette_high[palette_addr[8:1]]<=high_data;
  else high_q<=palette_high[palette_addr[8:1]];
  palette_read_high<=palette_addr[0];
  if(!low_collision)render_low_q<=palette_low[renderer_palette_index];
  if(!high_collision)render_high_q<=palette_high[renderer_palette_index];
  forward_low_valid<=low_collision;
  forward_high_valid<=high_collision;
  if(low_collision)forward_low<=low_data;
  if(high_collision)forward_high<=high_data;
 end
 always @* begin
  case(addr)
   8'h00:rdata={5'b0,control};
   8'h01:rdata={7'b0,(line>=480)};
   8'h02:rdata={5'b0,pending};
   8'h03:rdata={5'b0,enable};
   8'h04:rdata=vram_pointer[7:0];
   8'h05:rdata=vram_pointer[15:8];
   // 06 handled by the external memory response, never a palette read.
   8'h07:rdata={5'b0,inc};
   8'h08:rdata=scroll_x[7:0];
   8'h09:rdata={7'b0,scroll_x[8]};
   8'h0A:rdata=scroll_y[7:0];
   8'h0B:rdata={7'b0,scroll_y[8]};
   8'h0C:rdata={4'b0,bitmap_palette};
   8'h0D:rdata=(line>=480)?8'hFF:line[8:1];
   8'h0E:rdata=compare;
   8'h10:rdata=palette_pointer[7:0];
   8'h11:rdata={7'b0,palette_pointer[8]};
   8'h12:rdata=palette_q;
   default:rdata=8'hFF;
  endcase
 end
 always @(posedge clk)begin
  if(rst||cold_start)begin
   control<=0;pending<=0;enable<=0;inc<=1;vram_pointer<=0;
   scroll_x<=0;scroll_y<=0;bitmap_palette<=0;compare<=8'hFF;
   palette_pointer<=0;line<=0;
   active_control<=0;active_scroll_x<=0;active_scroll_y<=0;active_bitmap_palette<=0;
  end else begin
   pending<=cleared|events;
   if(raster_event)begin
    line<=raster_line;
    if(raster_line==FRAME_LATCH_LINE)begin
     active_control<=control;active_scroll_x<=scroll_x;active_scroll_y<=scroll_y;
     active_bitmap_palette<=bitmap_palette;
    end
   end
   if(commit)begin
    if(addr==8'h06)vram_pointer<=vram_pointer+increment;
    if(addr==8'h12)palette_pointer<=palette_pointer+1'b1;
    if(write)case(addr)
     8'h00:control<=wdata[2:0];
     8'h03:enable<=wdata[2:0];
     8'h04:vram_pointer[7:0]<=wdata;
     8'h05:vram_pointer[15:8]<=wdata;
     8'h07:inc<=(wdata<=4)?wdata[2:0]:3'b0;
     8'h08:scroll_x[7:0]<=wdata;
     8'h09:scroll_x[8]<=wdata[0];
     8'h0A:scroll_y[7:0]<=wdata;
     8'h0B:scroll_y[8]<=wdata[0];
     8'h0C:bitmap_palette<=wdata[3:0];
     8'h0E:compare<=wdata;
     8'h10:palette_pointer[7:0]<=wdata;
     8'h11:palette_pointer[8]<=wdata[0];
     default:begin end
    endcase
   end
  end
 end
endmodule
