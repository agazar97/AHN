// F04.3: local pattern/OAM mirrors, per-row priority sprite overlay.
module ahn8_vdp_bitmap_scanout #(
 parameter [10:0] LINE_BUDGET=11'd1600, URGENT_AT=11'd800
)(
 input wire sys_clk,sys_rst,enabled,
 input wire raster_event,input wire [9:0] raster_line,
 input wire [2:0] control,input wire [3:0] palette_bank,
 input wire [8:0] scroll_x,scroll_y,
 output wire [7:0] palette_index,input wire [11:0] palette_rgb,
 output wire [11:0] pattern_addr,input wire [31:0] pattern_data,
 output reg [8:0] oam_addr,input wire [7:0] oam_data,
 output wire sprite_overflow,
 output wire req_valid,output wire [22:0] req_addr,output wire urgent,
 input wire req_ready,rsp_valid,rsp_error,input wire [127:0] rsp_data,
 input wire pixel_clk,pixel_rst,input wire [9:0] x,y,
 output wire [23:0] rgb,
 output reg [15:0] lines_completed,lines_dropped,
 output reg [10:0] max_cycles,
 output wire busy
);
 localparam [4:0] IDLE=0,LAUNCH=1,CLEAR=2,O_CTRL=3,O_YLO=4,O_YHI=5,O_CHECK=6,
 O_XLO=7,O_XHI=8,O_ELO=9,O_EHI=10,O_STORE=11,S_PAT=12,S_LOAD=13,S_DRAW=14,
 S_NEXT=15,BG_START=16,SEND=17,WAIT=18,PIXELS=19,T_MAP_SEND=20,T_MAP_WAIT=21,
 T_PATTERN=22,T_LOAD=23,T_PIXELS=24,FINISH=25,PUBLISH=26,DRAIN=27;
 reg [4:0] state;
 reg [7:0] job_line;
 reg [3:0] job_palette;
 reg job_tile,job_sprites;
 // F06.1.8: bitmap and map bursts are mutually exclusive. Retain one
 // aligned address and a single raw 16-byte response. Local patterns
 // need a separate row because they are consumed alongside map entries.
 reg [11:0] block_addr;
 reg [8:0] pixel_index;
 reg [127:0] burst;
 reg [31:0] pattern_bits;
 reg [10:0] age;
 reg [5:0] tile_col;
 reg [2:0] tile_row,first_col,emit_col;
 wire [8:0] world_y=scroll_y+{1'b0,job_line};
 // One 8:1 word selector for both modes. Within a bitmap byte the
 // high nibble is displayed first. Pixel 2 selects the next byte.
 wire [2:0] word_index=job_tile ? tile_col[2:0] : pixel_index[4:2];
 wire [15:0] tile_entry=burst[word_index*16+:16];
 wire [1:0] bitmap_lane={pixel_index[1],!pixel_index[0]};
 wire [3:0] bitmap_nibble=tile_entry[bitmap_lane*4+:4];
 wire [2:0] pattern_row=tile_row^{3{tile_entry[14]}};
 // D600 is 128-byte aligned. The 3-bit block column wraps in-row.
 wire [11:0] fetch_block=job_tile ? {block_addr[11:3],tile_col[5:3]} : block_addr;
 wire [2:0] tile_nibble=emit_col^{3{tile_entry[13]}}^3'b001;
 // OAM scanner: byte reads pipelined one cycle apart. First 16 vertical
 // overlaps count even if entirely offscreen horizontally.
 reg [5:0] sprite_no;
 reg [4:0] selected;
 reg sprite_big;
 reg [7:0] ylo,xlo,elo;
 reg [3:0] spr_row,spr_col;
 reg [9:0] spr_left;
 reg [15:0] spr_entry;
 wire [15:0] top_word={oam_data,ylo};
 wire [8:0] rel_y={1'b0,job_line}-top_word[8:0];
 // With top in -256..255, the 9-bit modulo difference is unique for
 // every overlap involving visible rows (0..239).
 wire top_range=top_word[15:8]==8'h00||top_word[15:8]==8'hFF;
 wire hit=top_range&&rel_y<(sprite_big?9'd16:9'd8);
 wire [15:0] left_word={oam_data,xlo};
 // Apply flip only across the selected size.
 wire [3:0] flip_mask=sprite_big?4'hF:4'h7;
 wire [3:0] source_row=spr_row^(spr_entry[14]?flip_mask:4'h0);
 wire [3:0] source_col=spr_col^(spr_entry[13]?flip_mask:4'h0);
 wire [8:0] spr_pattern=sprite_big?{spr_entry[8:2],source_row[3],source_col[3]}:spr_entry[8:0];
 wire [2:0] row_select=state==S_DRAW?(source_col[2:0]^3'b001):tile_nibble;
 wire [3:0] spr_nibble=pattern_bits[row_select*4+:4];
 wire signed [10:0] sx=$signed({spr_left[9],spr_left})+$signed({7'b0,spr_col});
 wire sx_visible=sx>=0&&sx<320;
 assign pattern_addr=(state==S_PAT||state==S_LOAD||state==S_DRAW)?{spr_pattern,source_row[2:0]}:{tile_entry[8:0],pattern_row};
 always @*begin
  oam_addr={sprite_no,3'd6};
  case(state)
   O_YLO:oam_addr={sprite_no,3'd2};
   O_YHI:oam_addr={sprite_no,3'd3};
   O_XLO:oam_addr={sprite_no,3'd0};
   O_XHI:oam_addr={sprite_no,3'd1};
   O_ELO:oam_addr={sprite_no,3'd4};
   O_EHI:oam_addr={sprite_no,3'd5};
   default:begin end
  endcase
 end
 reg ov_valid;reg [7:0] ov_tag;
 assign sprite_overflow=enabled&&raster_event&&raster_line<480&&!raster_line[0]&&ov_valid&&ov_tag==raster_line[8:1];
 // Overlay entry: valid, high priority, palette index. Lowest index wins
 // within each priority; high priority can replace an earlier low sprite.
 reg [9:0] overlay[0:511];reg [9:0] overlay_q;
 reg [8:0] clear_index;
 reg need_clear;
 reg paint_pending;reg [9:0] paint_data;
 wire painting=state==S_DRAW&&sx_visible&&spr_nibble!=0;
 wire bg_emit=state==PIXELS||state==T_PIXELS;
 wire [3:0] bg_nibble=state==T_PIXELS?spr_nibble:bitmap_nibble;
 wire [7:0] bg_pal={state==T_PIXELS?tile_entry[12:9]:job_palette,bg_nibble};
 wire [8:0] overlay_read_addr=state==S_DRAW?sx[8:0]:pixel_index;
 // Paint and background clear both use the preceding overlay read address.
 reg bg_pending,bg_front_q;reg [8:0] overlay_addr_q;reg [7:0] bg_pal_q;
 wire clear_we=state==CLEAR||(state==IDLE&&need_clear);
 wire bg_clear=bg_pending&&job_sprites;
 wire paint_we=paint_pending&&(!overlay_q[9]||(paint_data[8]&&!overlay_q[8]));
 wire overlay_we=clear_we||bg_clear||paint_we;
 wire [8:0] overlay_wa=clear_we?clear_index:overlay_addr_q;
 wire [9:0] overlay_wd=clear_we||bg_clear?10'b0:paint_data;
 always @(posedge sys_clk)begin
  if(overlay_we)overlay[overlay_wa]<=overlay_wd;
  // Sequential pixels, separate sprite launches; no simultaneous same-address
  // read/write when the read result is consumed.
  if(!(overlay_we&&overlay_wa==overlay_read_addr))overlay_q<=overlay[overlay_read_addr];
 end
 assign palette_index=job_sprites&&overlay_q[9]&&(overlay_q[8]||!bg_front_q)?overlay_q[7:0]:bg_pal_q;
 reg publish_toggle=0;reg [7:0] publish_tag=0;
 reg write_pending;reg [9:0] write_addr;
 reg [11:0] line_ram[0:1023];reg [11:0] line_q;
 wire [9:0] read_addr={y[1],x[9:1]};
 wire schedule=raster_event&&(raster_line==523||(!raster_line[0]&&raster_line<478));
 wire [7:0] next_line=(raster_line==523)?8'd0:(raster_line[8:1]+1'b1);
 wire canceled=!enabled||age>=LINE_BUDGET;
 assign busy=state!=IDLE;
 assign req_valid=(state==SEND||state==T_MAP_SEND)&&!canceled;
 assign req_addr={7'h01,fetch_block,4'b0};
 // Reserve only background fetch phase with sprites (or tiles); CPU/debug
 // are free to use PSRAM throughout the local OAM/paint phase.
 assign urgent=!canceled&&((state>=SEND&&state<=T_PIXELS&&(job_tile||job_sprites))||(req_valid&&age>=URGENT_AT));
 // Data is consumed only after a successful response or pattern load.
 // These registers need neither a reset nor a per-pixel shift.
 always @(posedge sys_clk)begin
  if((state==WAIT || state==T_MAP_WAIT) && rsp_valid && !rsp_error && !canceled)
   burst<=rsp_data;
  if(state==S_LOAD || state==T_LOAD)pattern_bits<=pattern_data;
 end
 always @(posedge sys_clk)if(write_pending)line_ram[write_addr]<=palette_rgb;
 always @(posedge sys_clk)begin
  if(sys_rst)begin
   state<=IDLE;job_line<=0;job_palette<=0;job_tile<=0;job_sprites<=0;block_addr<=0;pixel_index<=0;
   age<=0;tile_col<=0;tile_row<=0;first_col<=0;emit_col<=0;
   sprite_no<=0;selected<=0;sprite_big<=0;ylo<=0;xlo<=0;elo<=0;spr_row<=0;spr_col<=0;spr_left<=0;spr_entry<=0;
   ov_valid<=0;ov_tag<=0;clear_index<=0;need_clear<=1;paint_pending<=0;paint_data<=0;
   bg_pending<=0;bg_front_q<=0;overlay_addr_q<=0;bg_pal_q<=0;write_pending<=0;write_addr<=0;
   publish_toggle<=0;publish_tag<=0;lines_completed<=0;lines_dropped<=0;max_cycles<=0;
  end else begin
   if(state!=IDLE&&state!=DRAIN&&age<2047)age<=age+1'b1;
   if(schedule&&state!=IDLE)lines_dropped<=lines_dropped+1'b1;
   if(sprite_overflow||!enabled)ov_valid<=0;
   paint_pending<=painting;paint_data<={1'b1,spr_entry[15],spr_entry[12:9],spr_nibble};
   bg_pending<=bg_emit;bg_front_q<=state==T_PIXELS&&tile_entry[15]&&bg_nibble!=0;overlay_addr_q<=overlay_read_addr;bg_pal_q<=bg_pal;
   write_pending<=bg_pending;write_addr<={job_line[0],overlay_addr_q};
   if(clear_we)begin
    if(clear_index==319)begin clear_index<=0;need_clear<=0;end
    else clear_index<=clear_index+1'b1;
   end
   if(state!=IDLE&&state!=DRAIN&&canceled)begin
    if((state==WAIT||state==T_MAP_WAIT)&&!rsp_valid)state<=DRAIN;else state<=IDLE;
    lines_dropped<=lines_dropped+1'b1;paint_pending<=0;bg_pending<=0;write_pending<=0;
    need_clear<=1;clear_index<=0;
   end else case(state)
    IDLE:if(schedule&&enabled)begin job_line<=next_line;age<=0;state<=LAUNCH;end
    LAUNCH:begin
     job_tile<=!control[1];job_sprites<=control[2];job_palette<=palette_bank;
     sprite_no<=0;selected<=0;
     if(!control[0])state<=IDLE;
     else if(control[2])begin
      if(need_clear)state<=CLEAR;else state<=O_CTRL;
     end else state<=BG_START;
    end
    CLEAR:if(clear_index==319)state<=O_CTRL;
    O_CTRL:state<=O_YLO;
    O_YLO:begin sprite_big<=oam_data[1];if(oam_data[0])state<=O_YHI;else state<=S_NEXT;end
    O_YHI:begin ylo<=oam_data;state<=O_CHECK;end
    O_CHECK:if(!hit)state<=S_NEXT;
     else if(selected==16)begin ov_valid<=1;ov_tag<=job_line;state<=BG_START;end
     else begin selected<=selected+1'b1;spr_row<=rel_y[3:0];state<=O_XLO;end
    O_XLO:state<=O_XHI;
    O_XHI:begin xlo<=oam_data;state<=O_ELO;end
    O_ELO:begin spr_left<=left_word[9:0];
     if(!((left_word[15:9]==0&&left_word[8:0]<320)||(left_word[15:8]==8'hFF&&left_word[7:0]>=241)))state<=S_NEXT;else state<=O_EHI;
    end
    O_EHI:begin elo<=oam_data;state<=O_STORE;end
    O_STORE:begin spr_entry<={oam_data,elo};spr_col<=0;state<=S_PAT;end
    S_PAT:state<=S_LOAD;
    S_LOAD:state<=S_DRAW;
    S_DRAW:begin
     if((!sprite_big&&spr_col==7)||spr_col==15)state<=S_NEXT;
     else begin spr_col<=spr_col+1'b1;if(spr_col==7)state<=S_PAT;end
    end
    S_NEXT:if(sprite_no==63)state<=BG_START;else begin sprite_no<=sprite_no+1'b1;state<=O_CTRL;end
    BG_START:begin
     pixel_index<=0;
     if(job_tile)begin
      tile_col<=scroll_x[8:3];first_col<=scroll_x[2:0];
      tile_row<=world_y[2:0];block_addr<={9'h1AC+{3'b0,world_y[8:3]},3'b0};state<=T_MAP_SEND;
     end else begin block_addr<={1'b0,job_line,3'b0}+{3'b0,job_line,1'b0};state<=SEND;end
    end
    SEND:if(req_ready)state<=WAIT;
    WAIT:if(rsp_valid)begin
     if(rsp_error)begin state<=IDLE;lines_dropped<=lines_dropped+1'b1;need_clear<=1;clear_index<=0;end
     else state<=PIXELS;
    end
    PIXELS:begin
     if(pixel_index==319)state<=FINISH;
     else begin
      pixel_index<=pixel_index+1'b1;
      if(pixel_index[4:0]==31)begin block_addr<=block_addr+12'd1;state<=SEND;end
     end
    end
    T_MAP_SEND:if(req_ready)state<=T_MAP_WAIT;
    T_MAP_WAIT:if(rsp_valid)begin
     if(rsp_error)begin state<=IDLE;lines_dropped<=lines_dropped+1'b1;need_clear<=1;clear_index<=0;end
     else state<=T_PATTERN;
    end
    T_PATTERN:state<=T_LOAD;
    T_LOAD:begin
     emit_col<=first_col;first_col<=0;state<=T_PIXELS;
    end
    T_PIXELS:begin
     if(pixel_index==319)state<=FINISH;
     else begin
      pixel_index<=pixel_index+1'b1;
      if(emit_col==7)begin
       tile_col<=tile_col+1'b1;
       if(tile_col[2:0]==7)state<=T_MAP_SEND;else state<=T_PATTERN;
      end else emit_col<=emit_col+1'b1;
     end
    end
    FINISH:state<=PUBLISH;
    PUBLISH:begin
     publish_tag<=job_line;publish_toggle<=!publish_toggle;state<=IDLE;
     lines_completed<=lines_completed+1'b1;if(age>max_cycles)max_cycles<=age;
    end
    DRAIN:if(rsp_valid)state<=IDLE;
    default:state<=IDLE;
   endcase
  end
 end
 // One published tag per logical line. Data remains stable until next job
 // completes. Two-stage toggle plus extra capture cycle.
 (* async_reg="true" *) reg [1:0] pub_sync=0;
 reg pub_seen=0,pub_settle=0;
 reg [7:0] ready_tag=0;
 reg ready_valid=0,line_valid=0;
 reg pixel_visible=0;
 wire [9:0] next_y=(y==524)?10'd0:y+1'b1;
 always @(posedge pixel_clk)begin
  line_q<=line_ram[read_addr];
  if(pixel_rst)begin
   pub_sync<=0;pub_seen<=0;pub_settle<=0;ready_tag<=0;ready_valid<=0;line_valid<=0;pixel_visible<=0;
  end else begin
   pub_sync<={pub_sync[0],publish_toggle};
   if(pub_settle)begin
    ready_tag<=publish_tag;ready_valid<=1;pub_seen<=pub_sync[1];pub_settle<=0;
   end else if(pub_sync[1]!=pub_seen)pub_settle<=1;
   // At the transition into a logical row, consume the ready tag once.
   // Clear stale tags at VBlank start before the next frame is prepared.
   if(x==799)begin
    if(next_y==480)begin ready_valid<=0;line_valid<=0;end
    else if(next_y<480&&!next_y[0])begin
     line_valid<=ready_valid&&(ready_tag==next_y[8:1]);
     ready_valid<=0;
    end
   end
   pixel_visible<=line_valid&&x<640&&y<480;
  end
 end
 assign rgb=pixel_visible?{line_q[11:8],line_q[11:8],line_q[7:4],line_q[7:4],line_q[3:0],line_q[3:0]}:24'b0;
endmodule
