// AHN-8 F.0.2 system bus and memory mapper, exact logical map.
// External port: accept once on ext_valid&&ext_ready. Response may return on
// same or later rising edge; ext_rsp_valid is a one-cycle completion pulse.
// Warm reset is only qualified with the external port drained. Cold clearing
// of PSRAM is owned by its adapter; ext_initialized gates guest access.
module ahn8_mmu #(
 parameter [15:0] BANK_COUNT=128,
 parameter USE_BIOS=1,
 parameter VIDEO_DEMO=0, FRAME_LATCH_LINE=0,
 parameter ENABLE_AUDIO=0, ENABLE_EXT_IO=0,ENABLE_SPI=0,ENABLE_UART=0,
 parameter PROGRAM_PAGES=7 // 1..7 resident 4 KiB pages; remainder external
)(
 input wire clk, rst, cold_start, ext_initialized,
 input wire [7:0] gpio_in, output wire [7:0] gpio_out,gpio_oe,
 input wire [1:0] i2c_in, output wire [1:0] i2c_low,
 input wire spi_miso, output wire spi_sck,spi_mosi,spi_cs_n,
 input wire uart_rx, output wire uart_tx,
 input wire pico_rx, output wire pico_tx,
 input wire sd_miso, output wire sd_sclk,sd_mosi,sd_cs_n,sd_activity,sd_ready,
 input wire audio_tick, output wire audio_sample_valid, output wire [15:0] audio_left,audio_right,
 input wire raster_event, input wire [9:0] raster_line,
 output wire vdp_irq, input wire sprite_overflow,
 output wire pic_irq,
 output wire debug_ms_tick,
 output wire [2:0] vdp_control, output wire [3:0] vdp_palette_bank,
 output wire [8:0] vdp_scroll_x,vdp_scroll_y,
 input wire [7:0] vdp_palette_index,output wire [11:0] vdp_palette_rgb,
 input wire req_valid, req_write,
 input wire [15:0] req_addr,
 input wire [7:0] req_wdata,
 // commit is a CPU retirement intent; local guards qualify it with readiness.
 input wire commit, cpu_slot,
 output wire rsp_ready,
 output reg [7:0] rsp_rdata,
 output wire initialized,
 output reg fault,
 output reg [7:0] bank,
 output reg overlay,
 output wire ext_valid,
 output wire ext_write,
 output wire [22:0] ext_addr,
 output wire [7:0] ext_wdata,
 input wire ext_ready, ext_rsp_valid, ext_error,
 input wire [7:0] ext_rdata
);
 localparam [3:0] ROM=0,ZERO_ROM=1,PRG=2,EXT=3,MMU=4,UNASSIGNED=5,INVALID=6,VDP=7,APU=8,TIMER_PIC=9,SD=10,INPUT_DEV=11,EXT_IO=12,SPI=13,UART=14;
 localparam [2:0] IDLE=0,READ_LOCAL=1,CAPTURE=2,SEND_EXT=3,WAIT_EXT=4,RESPONSE=5,FAULTED=6;
 localparam [15:0] BANKS=BANK_COUNT;
 localparam [15:0] PROGRAM_END=16'h1000+(PROGRAM_PAGES*4096);
 localparam integer CLEAR_WIDTH=$clog2(PROGRAM_PAGES*4096);
 localparam [CLEAR_WIDTH-1:0] CLEAR_LAST=(PROGRAM_PAGES*4096)-1;
 reg [2:0] state; reg [3:0] region;
 reg [15:0] addr;
 reg [7:0] wdata;
 reg write_latched;
 reg [22:0] physical;
 reg local_init_done=0,clear_busy=0,active_session=0;
 reg [CLEAR_WIDTH-1:0] clear_addr=0;
 wire [14:0] clear_addr_full={{(15-CLEAR_WIDTH){1'b0}},clear_addr};
 wire bank_valid=(BANK_COUNT==256)||(bank<8'd128);
 // For a single resident page, only the 12-bit offset is needed.
 // The PRG region guard already establishes page 1 on relevant accesses.
 wire [14:0] program_addr=(PROGRAM_PAGES==1) ? {3'b0,addr[11:0]} : addr[14:0]-15'h1000;
 wire [7:0] rom_byte, program_byte;
 generate if(USE_BIOS) begin: bios
  ahn8_boot_rom rom(.clk(clk),.addr(addr[11:0]),.data(rom_byte));
 end else if(VIDEO_DEMO==3&&ENABLE_AUDIO)begin: audio_sprite_demo
  ahn8_audio_sprite_demo_rom rom(.clk(clk),.addr(addr[11:0]),.data(rom_byte));
 end else if(VIDEO_DEMO==3)begin: sprite_demo
  ahn8_sprite_demo_rom rom(.clk(clk),.addr(addr[11:0]),.data(rom_byte));
 end else if(VIDEO_DEMO==2)begin: tile_demo
  ahn8_tile_demo_rom rom(.clk(clk),.addr(addr[11:0]),.data(rom_byte));
 end else if(VIDEO_DEMO)begin: graphics_demo
  ahn8_video_demo_rom rom(.clk(clk),.addr(addr[11:0]),.data(rom_byte));
 end else begin: diagnostic
  ahn8_mmu_diag_rom rom(.clk(clk),.addr(addr[11:0]),.data(rom_byte));
 end endgenerate
 // APU busy is relevant only in the APU region. Qualify ordinary
 // peripherals directly, without routing the APU wait through CPU
 // commit and then back through each peripheral's side-effect logic.
 wire response_available,local_commit;
 assign response_available=(state==RESPONSE)&&initialized&&!rst&&!fault;
 assign local_commit=response_available&&commit;
 // Up to full 28 KiB program RAM; upper pages can relocate to physical memory.
 // Clearing is explicit, never a synthesizer-generated whole-array reset.
 ahn8_program_ram #(.PAGES(PROGRAM_PAGES)) program_ram(.clk(clk),
  .addr(clear_busy?clear_addr_full:program_addr),
  .we(clear_busy||(local_commit && write_latched && region==PRG && !cold_start)),
  .wdata(clear_busy?8'b0:wdata),.rdata(program_byte));
 // F09.6.3: polling-only expansion I/O. Inputs pass two synchronizer
 // stages, while output latches and directions update at MMU commit.
 wire [7:0] ext_io_rdata;
 generate if(ENABLE_EXT_IO)begin: expansion_io
  reg [7:0] gpio_latch=0,gpio_dir=0;
  reg [1:0] i2c_drive=0;
  (* async_reg="true" *) reg [9:0] pin_sync0=0,pin_sync1=0;
  always @(posedge clk)begin
   pin_sync0<={i2c_in,gpio_in};
   pin_sync1<=pin_sync0;
   if(rst||cold_start)begin
    gpio_dir<=0;gpio_latch<=0;i2c_drive<=0;
   end else if(local_commit&&write_latched&&region==EXT_IO)begin
    case(addr[3:0])
     4'h1:gpio_latch<=wdata;
     4'h2:gpio_dir<=wdata;
     4'h8:i2c_drive<=wdata[1:0];
     default:;
    endcase
   end
  end
  assign gpio_out=gpio_latch;
  assign gpio_oe=gpio_dir;
  assign i2c_low=i2c_drive;
  // Exact region decode below ensures no register aliases.
  // GPIO interrupt controls are reserved until IRQ7 is implemented.
  reg [7:0] data;
  always @* begin
   case(addr[3:0])
    4'h0:data=pin_sync1[7:0];
    4'h1:data=gpio_latch;
    4'h2:data=gpio_dir;
    4'h8:data={6'b0,i2c_drive};
    4'h9:data={6'b0,pin_sync1[9:8]};
    default:data=8'hff;
   endcase
  end
  assign ext_io_rdata=data;
 end else begin: no_expansion_io
  assign gpio_out=0;assign gpio_oe=0;assign i2c_low=0;
  assign ext_io_rdata=8'hff;
 end endgenerate
 // Separate F900..F906 general-purpose SPI; no access to the SD engine.
 wire [7:0] spi_rdata;
 generate if(ENABLE_SPI)begin: exp_spi
  ahn8_spi master(.clk(clk),.rst(rst||cold_start),.addr(addr[2:0]),.wdata(wdata),
   .write_commit(local_commit&&write_latched&&region==SPI),
   .rdata(spi_rdata),.miso(spi_miso),.sck(spi_sck),.mosi(spi_mosi),.cs_n(spi_cs_n));
 end else begin: no_exp_spi
  assign spi_rdata=8'hff;assign spi_sck=0;assign spi_mosi=1;assign spi_cs_n=1;
 end endgenerate
 // Independent expansion UART FB00..FB07. Read token captured before
 // response; consume exactly once on CPU commit, even if response stalls.
 wire [7:0] uart_rdata;
 generate if(ENABLE_UART)begin: exp_uart
  ahn8_uart serial(.clk(clk),.rst(rst||cold_start),.addr(addr[2:0]),.wdata(wdata),
   .write(write_latched),.commit(local_commit&&region==UART),
   .read_capture(state==CAPTURE&&region==UART&&!write_latched),
   .rdata(uart_rdata),.rx(uart_rx),.tx(uart_tx));
 end else begin: no_exp_uart
  assign uart_rdata=8'hff;assign uart_tx=1;
 end endgenerate
 wire [15:0] vram_pointer;
 wire [7:0] vdp_rdata;
 wire vdp_initialized;
 ahn8_vdp_mmio #(.FRAME_LATCH_LINE(FRAME_LATCH_LINE)) vdp(.clk(clk),.rst(rst),.cold_start(cold_start),
  .addr(addr[7:0]),.wdata(wdata),.commit(local_commit&&(region==VDP)),.write(write_latched),
  .raster_event(raster_event),.raster_line(raster_line),.rdata(vdp_rdata),.vram_pointer(vram_pointer),
  .initialized(vdp_initialized),.irq(vdp_irq),.sprite_overflow(sprite_overflow),.active_control(vdp_control),.active_scroll_x(vdp_scroll_x),.active_scroll_y(vdp_scroll_y),.active_bitmap_palette(vdp_palette_bank),.renderer_palette_index(vdp_palette_index),.renderer_palette_rgb(vdp_palette_rgb));
 wire apu_ready,apu_init; wire [7:0] apu_rdata;
 generate if(ENABLE_AUDIO)begin: audio
  ahn8_apu_f050 apu(.clk(clk),.rst(rst||cold_start),.sample_tick(audio_tick),
   .addr(addr[7:0]),.wdata(wdata),.write_commit(local_commit&&apu_ready&&write_latched&&region==APU),
   .rdata(apu_rdata),.ready(apu_ready),.initialized(apu_init),.sample_valid(audio_sample_valid),
   .left(audio_left),.right(audio_right));
 end else begin: no_audio
  assign apu_ready=1;assign apu_init=1;assign apu_rdata=8'hff;
  assign audio_sample_valid=0;assign audio_left=0;assign audio_right=0;
 end endgenerate
 wire input_irq,ms_tick;
 assign debug_ms_tick=ms_tick;
 wire [7:0] input_data;
 ahn8_input bridge(.clk(clk),.rst(rst||cold_start),.ms_tick(ms_tick),
  .rx(pico_rx),.tx(pico_tx),.irq(input_irq),.addr(addr[7:0]),.wdata(wdata),.write(write_latched),
  .read_capture(state==CAPTURE&&region==INPUT_DEV&&!write_latched),
  .commit(local_commit&&region==INPUT_DEV),.rdata(input_data));
 wire sd_initialized,sd_irq;
 wire [7:0] sd_rdata;
 ahn8_sd storage(.clk(clk),.rst(rst||cold_start),.addr(addr[9:0]),.wdata(wdata),
  .write_commit(local_commit&&write_latched&&(region==SD)),
  .sd_miso(sd_miso),.sd_sclk(sd_sclk),.sd_mosi(sd_mosi),.sd_cs_n(sd_cs_n),.sd_activity(sd_activity),.sd_ready(sd_ready),
  .rdata(sd_rdata),.initialized(sd_initialized),.sd_irq(sd_irq));
 assign initialized=local_init_done && ext_initialized && vdp_initialized && apu_init && sd_initialized && !cold_start;
 // F06.1.7: schedule the timer RAM port independently of APU ready.
 // A response can commit only on cpu_slot. Reservation is speculative,
 // and never grants a register write. Keep the CPU commit handshake.
 wire timer_response=(state==RESPONSE) && (region==TIMER_PIC) && write_latched;
 wire timer_window=timer_response && cpu_slot;
 wire [7:0] timer_pic_rdata;
 ahn8_timer_pic timer_pic(.clk(clk),.rst(rst||cold_start),.addr(addr[7:0]),.wdata(wdata),
  .read_capture(state==CAPTURE&&region==TIMER_PIC&&!write_latched),
  .write_window(timer_window),
  .write_commit(timer_response && local_commit),
  .vdp_irq(vdp_irq),.sd_irq(sd_irq),.input_irq(input_irq),.ms_tick(ms_tick),.irq(pic_irq),.rdata(timer_pic_rdata));
 wire [7:0] mmu_read_data=addr[1] ? (addr[0]?BANKS[15:8]:BANKS[7:0]) :
                                      (addr[0]?{7'b0,overlay}:bank);
 assign rsp_ready=response_available&&(region!=APU||apu_ready);
 assign ext_valid=(state==SEND_EXT)&&initialized&&!rst&&!fault;
 assign ext_write=write_latched;assign ext_addr=physical;assign ext_wdata=wdata;
 always @(posedge clk) begin
  if(cold_start)begin local_init_done<=0;clear_busy<=1;clear_addr<=0;end
  else if(clear_busy)begin
   if(clear_addr==CLEAR_LAST)begin clear_busy<=0;local_init_done<=1;end
   else clear_addr<=clear_addr+1'b1;
  end
 end
 always @(posedge clk) begin
  if(rst||cold_start)begin
   state<=IDLE;region<=ROM;addr<=0;wdata<=0;write_latched<=0;physical<=0;
   rsp_rdata<=0;bank<=0;overlay<=0;fault<=0;active_session<=0;
  end else if(active_session && !ext_initialized)begin
   // Loss of backing-store readiness must not allow a stale response after CPU reset.
   fault<=1;state<=FAULTED;
  end else if(initialized)begin
   active_session<=1;
   case(state)
    IDLE:if(req_valid)begin
     addr<=req_addr;wdata<=req_wdata;write_latched<=req_write;
     if(req_addr<16'h1000)begin region<=ROM;state<=READ_LOCAL;end
     else if(req_addr<16'h8000)begin
      if(!overlay)begin region<=ZERO_ROM;state<=READ_LOCAL;end
      else if(req_addr<PROGRAM_END)begin region<=PRG;state<=READ_LOCAL;end
      else begin region<=EXT;physical<={7'b0,req_addr};state<=SEND_EXT;end
     end
     else if(req_addr<16'hE000)begin region<=EXT;physical<={7'b0,req_addr};state<=SEND_EXT;end
     else if(req_addr<16'hF000)begin
      if(bank_valid)begin region<=EXT;physical<={3'b001,bank,req_addr[11:0]};state<=SEND_EXT;end
      else begin region<=INVALID;state<=READ_LOCAL;end
     end else if(req_addr[15:8]==8'hF1)begin
      region<=VDP;
      if(req_addr[7:0]==8'h06)begin physical<={7'h01,vram_pointer};state<=SEND_EXT;end
      else state<=READ_LOCAL;
     end else if(ENABLE_AUDIO&&req_addr[15:8]==8'hF2)begin region<=APU;state<=READ_LOCAL;end
     else if(req_addr[15:8]==8'hF3)begin region<=TIMER_PIC;state<=READ_LOCAL;end
     else if(req_addr[15:8]==8'hF4)begin region<=INPUT_DEV;state<=READ_LOCAL;end
     else if(req_addr[15:8]==8'hF5 || req_addr[15:9]==7'h7B)begin region<=SD;state<=READ_LOCAL;end
     else if(ENABLE_UART&&req_addr[15:3]==13'h1F60)begin region<=UART;state<=READ_LOCAL;end
     else if(ENABLE_SPI&&req_addr[15:3]==13'h1F20&&req_addr[2:0]!=3'h7)begin region<=SPI;state<=READ_LOCAL;end
     else if(ENABLE_EXT_IO&&((req_addr[15:2]==14'h3E00&&req_addr[1:0]!=2'b11)||(req_addr[15:1]==15'h7D04)))begin region<=EXT_IO;state<=READ_LOCAL;end
     else begin region<=(req_addr<=16'hF003) ? MMU : UNASSIGNED;state<=READ_LOCAL;end
    end
    READ_LOCAL:if(region!=APU||apu_ready)state<=CAPTURE;
    CAPTURE:if(region==APU&&!apu_ready)state<=READ_LOCAL;else begin
     // Select exactly one inverted byte. Unmapped regions contribute zero,
     // so the final inversion returns FF without a separate default mux.
     rsp_rdata<=~({8{(region==ROM)}} & ~rom_byte |
       {8{(region==ZERO_ROM)}} & ~8'h00 |
       {8{(region==PRG)}} & ~program_byte |
       {8{(region==VDP)}} & ~vdp_rdata |
       {8{(region==APU)}} & ~apu_rdata |
       {8{(region==TIMER_PIC)}} & ~timer_pic_rdata |
       {8{(region==INPUT_DEV)}} & ~input_data |
       {8{(region==SD)}} & ~sd_rdata |
       {8{(region==EXT_IO)}} & ~ext_io_rdata |
       {8{(region==SPI)}} & ~spi_rdata |
       {8{(region==UART)}} & ~uart_rdata |
       {8{(region==MMU)}} & ~mmu_read_data);
     state<=RESPONSE;
    end
    SEND_EXT:if(ext_ready)begin
     if(ext_rsp_valid)begin
      if(ext_error)begin fault<=1;state<=FAULTED;end
      else begin rsp_rdata<=ext_rdata;state<=RESPONSE;end
     end else state<=WAIT_EXT;
    end
    WAIT_EXT:if(ext_rsp_valid)begin
     if(ext_error)begin fault<=1;state<=FAULTED;end
     else begin rsp_rdata<=ext_rdata;state<=RESPONSE;end
    end
    RESPONSE:if(region==APU&&!apu_ready)state<=READ_LOCAL;else if(commit&&rsp_ready)begin
     if(write_latched&&region==MMU)begin
      if(addr[1:0]==0)bank<=wdata;
      if(addr[1:0]==1)overlay<=wdata[0];
     end
     state<=IDLE;
    end
    default:state<=FAULTED;
   endcase
  end
 end
endmodule

// Seven 4096-byte synchronous arrays. Explicit banking prevents wasting a
// full 32 KiB in tools that round up a non-power-of-two memory.
module ahn8_program_ram #(parameter PAGES=7)(
 input wire clk,
 input wire [14:0] addr,
 input wire we,
 input wire [7:0] wdata,
 output wire [7:0] rdata
);
 wire [2:0] page=addr[14:12];
 wire [8*PAGES-1:0] bank_data;
 reg [2:0] read_page;
 always @(posedge clk)read_page<=page;
 genvar g;
 generate for(g=0;g<PAGES;g=g+1)begin: pages
  localparam [2:0] THIS_PAGE=g;
  reg [7:0] bytes[0:4095];
  reg [7:0] q;
  always @(posedge clk) begin
   if(we&&page==THIS_PAGE)bytes[addr[11:0]]<=wdata;
   if(page==THIS_PAGE)q<=bytes[addr[11:0]];
  end
  assign bank_data[g*8+:8]=q;
 end endgenerate
 assign rdata=read_page<PAGES ?bank_data[read_page*8+:8]:8'hFF;
endmodule
