# AHN-8 Hardware Architecture Specification
**Revision:** 1.0 — implementation baseline / pre-schematic  
**Date:** 18 December 2026  
**Target:** Sipeed Tang Nano 9K (GW1NR-LV9QN88PC6/I5), Raspberry Pi Pico (RP2040)  
**Status:** architecture specified; board constraints, synthesis, timing, electrical schematic and hardware acceptance remain open.

## 1. Compatibility and scope

The frozen Studio v2.3.1 release, ISA v1.0, BIOS ABI 1.2, compiler/SDK, boot ROM and disk image are the software reference. Neither the instruction encodings nor the allocated MMIO registers shall change. The FPGA executes the native AHN-8 instructions; the RP2040 is a USB HID bridge only. No audio input, networking, operating-system rewrite or HDMI audio in Rev A.

Reference deliverables (SHA-256 verified against the release artifacts):
- Studio v2.3.1 source ZIP: `98ee5cc250b96b1922232c62ca57e4995dca3714fcb642503418b770a4acc826`
- System v2.3.1 ZIP: `950564034e454659dc70a3b6caf487a0e308c8d4a09e5833f184642b41f0187e`
- System ZIP contents include the 4096-byte boot ROM, system shell, EDITOR.A8X, AHN-8/23 font and raw disk image.
- Functional reference: `src/Ahn8.Core/{Cpu,State,Opcode,Decoder,Alu,SystemBus,VirtualClock,VideoDevice,AudioDevice,TimerDevice,InterruptController,InputDevice,InputBridgeProtocol,StorageDevice,GpioDevice}.cs`.
- Source reference documents: ISA Specification v1.0, Computer Architecture Reference Manual v1.0, Boot Firmware Specification v1.0, BIOS/SDK v2.1 baseline plus release-v2.3.1 changes.

Compatibility tiers:
1. ISA, memory map, register masks, read/write side effects, IRQ behavior and file formats: normative.
2. CPU nominal instruction timing: reference accepted byte transfers + one internal cycle per non-stopped boundary; additional memory wait cycles allowed and measured.
3. Video/audio timing: preserve visible format, frame/scanline event ordering and sample math; electrical clocks and real-device latency need validation.
4. New SPI, I2C and UART blocks occupy previously unused space and are hardware-only extensions until a later emulator/SDK integration. No changes to frozen Studio.

## 2. RTL structure

Verilog-2005 synthesizable RTL; testbenches may use SystemVerilog. Use vendor-independent logic wherever possible, and isolate Gowin PLL, serializer, PSRAM and I/O primitives behind board wrappers. Use synchronous enables rather than fabric-generated clocks or combinational clock gating.

```text
ahn8_tang9k_top
+-- board_clock_reset
|   +-- pll_video, pll_memory, reset_sequencer, tick_generators
+-- ahn8_soc
|   +-- ahn8_cpu
|   |   +-- decode, regfile, alu, execution_fsm
|   +-- cpu_slot_scheduler
|   +-- system_bus
|   |   +-- mmu, address_decoder, debug_master_mux
|   +-- memory_subsystem
|   |   +-- boot_rom, program_ram, psram_arbiter, psram_adapter
|   +-- vdp
|   |   +-- vdp_regs, sprite_shadow, palette, line_renderer,
|   |       line_buffers, raster_events, video_timing
|   +-- apu
|   |   +-- apu_regs, voice_scheduler, envelope, phase, sine_rom, mixer
|   +-- timers, interrupt_controller
|   +-- input_device, input_bridge_uart
|   +-- sd_controller, sd_spi_engine, sector_ram
|   +-- gpio, expansion_spi, expansion_i2c, expansion_uart
|   +-- debug_core, debug_uart
+-- board_video_out (TMDS encoder, 5x DDR serializers, output buffers)
+-- board_audio_out (I2S, sample CDC FIFO)
+-- board_io (pin buffers, switches, LEDs)
```

All peripheral register transactions occur in the system domain. Cross only explicit data streams or synchronized events into/out of other domains.

| Module | Key interface |
|---|---|
| CPU | Byte-bus master, clock enable, IRQ level, latched NMI, reset, halt/step, retirement trace |
| Bus/MMU | Single accepted byte request to mapped device; physical memory address; debug peek capability |
| Memory arbiter | CPU/VDP/debug/cache/initialization requester ports; tagged response to originating requester |
| VDP | MMIO, VRAM requests, scanline-ready buffers, raster events, IRQ0 |
| APU | MMIO, sample tick, signed stereo samples with valid/ready |
| Timers | MMIO, 1 MHz tick, four IRQ requests |
| PIC | MMIO, raw request bits, single CPU IRQ |
| Input | MMIO, bridge frames, 1 ms tick, IRQ5 |
| Storage | MMIO, 512-byte buffer, selected LBA, SPI controller, 1 MHz timeout, IRQ6 |
| GPIO | MMIO, input synchronization, 1 MHz sample, eight pin enables, IRQ7 |
| Expansion | MMIO and separate SPI/I2C/UART pins; polling in Rev A |
| Debug | UART link, CPU boundary control, trace, isolated master, memory access |

## 3. Byte-bus interface contract

Internal single-outstanding request, synchronous system clock; no tri-state on internal bus.

| Signal | Width | Direction (master perspective) | Meaning |
|---|---:|---|---|
| clk_sys | 1 | In | Continuous fabric clock |
| rst_sys | 1 | In | Synchronous active-high reset |
| req_valid | 1 | Out | Request is present and held |
| req_write | 1 | Out | 1 write; 0 read |
| req_addr | 16 | Out | Logical byte address |
| req_wdata | 8 | Out | Write data |
| req_peek | 1 | Out | Side-effect-free read (debug master only) |
| req_fetch | 1 | Out | Opcode/operand fetch trace qualifier |
| rsp_ready | 1 | In | Selected target can complete at this edge |
| rsp_rdata | 8 | In | Valid read result at accepted edge |
| commit | 1 | Derived | One completion pulse: valid AND ready AND allowed commit slot |

Rules:
- The master holds request fields until commit and then retires that request. No second request can replace it before completion.
- A CPU request is issued early in its nominal 4 MHz slot; response is committed only at a CPU slot boundary when ready. If not ready, the CPU repeats the wait slot, not the transaction. Internal state and PC/SP changes associated with a transfer take effect once.
- For synchronous BRAM, launch the read before the slot boundary; latch result. For PSRAM, issue one internal command, remember the outstanding tag, and latch data until the CPU commit. On writes acknowledge only after physical commit or entry in a coherent, lossless write queue. Do not retry device commands.
- An MMIO device sees exactly one commit pulse; read data is sampled from its pre-commit state. All destructive reads (e.g. keyboard pop, VRAM pointer advance) and commands occur exactly once.
- On an exact system tick tie, bus commit precedes timers, video events, audio, input, storage, GPIO. The reference emulator orders ticks between accepted transfers; CDC quantization is bounded and tested rather than claimed perfectly identical.
- A debugger peek returns the same defined value without clearing flags, consuming FIFO data, latching multi-byte counters or advancing pointers. For memory snapshots, halt at a boundary; use explicit physical-memory commands for inactive banks and ROM.
- ROM writes, invalid-bank writes and unassigned writes are ignored; invalid/unassigned reads return FF. No processor bus-error exception is added.
- PSRAM catastrophic failure: set a hardware diagnostic, stop guest execution in a recoverable hardware-fault state, keep debugger alive; never silently return arbitrary data for legitimate RAM.

Example: load, zero wait and two wait slots
```text
                slot 0      slot 1      slot 2      slot 3
zero wait       issue/OK    next req
two waits       issue/wait  hold/wait   hold/OK     next req
req_valid       ---------- stays asserted ----------|
MMIO commit                           one edge only ^
```
An instruction taking three fetched bytes plus one data transfer plus one internal cycle is nominally five CPU slots (1.25 us at 4 MHz), plus actual wait slots.

## 4. CPU implementation

Eight 8-bit registers R0–R7 and four aliased little-endian pairs RP0–RP3, 16-bit PC and SP, status bits Z/C/N/V/I in bits 0–4; upper status bits read zero. Implement flags and all encodings from existing Alu/Decoder/Cpu reference, not a new ISA. 8/16-bit add/sub/compare use shared datapath resources; word memory is two ordered byte transfers with 16-bit address wrap. Latch effective address and overlapping register operands before transfers.

Recommended microstates: RESET_VECTOR_LO/HI, BOUNDARY, FETCH_OPCODE, FETCH_SELECTOR, FETCH_IMMEDIATE_LO/HI (only as required), EXECUTE, MEMORY_READ/WRITE_LO/HI, STACK_PUSH/POP, VECTOR_LO/HI, INTERNAL, HALT_WAIT, ILLEGAL_STOP. Hardwired control FSM, no embedded interpreter or microcode ROM required. Reserved opcode or invalid selector faults immediately without fetching additional bytes. No change to instruction encodings.

Reset: clear registers deterministically to match emulator, SP=E000, status=0, read little-endian reset vector at 0000. NMI vector=0002, IRQ vector=0004, software INT n vector=0006+2*n. On interrupt push PC high then low, status last; clear I; RETI pops status then PC low/high. Interrupt acceptance at boundary in order reset > illegal-stop guard > pending eligible NMI > enabled IRQ > HALT wait > fetch next instruction. Match nested NMI state and IRQ/INT nesting; no new interrupt vector for expansion. HALT is guest state (peripherals keep ticking, can wake on valid interrupt); debugger halt is independent and stops CPU boundary advancement.

Use a 32-bit NMI nested-depth implementation with defined overflow diagnostic (reference implementation uses a 64-bit counter). Normal software cannot reach that limit in practice; differential test nested INT/IRQ inside NMI. Expose retire pulse, start PC, raw fetched bytes, kind (retired/reset/NMI/IRQ/wait/fault/stopped), post-state and accepted byte trace in simulation. Hardware debug trace may omit deep history to save BRAM.

## 5. Memory subsystem

### Logical addresses (immutable)

| Range | Size | Reset and mapping |
|---|---:|---|
| 0000–0FFF | 4 KiB | Always ROM |
| 1000–7FFF | 28 KiB | ROM at reset, program RAM if F001 bit0=1 |
| 8000–DFFF | 24 KiB | Fixed data/stack RAM |
| E000–EFFF | 4 KiB | Selected bank window |
| F000–FFFF | 4 KiB | MMIO |
| F000 | 1 | R/W bank index (8 bits; invalid retained) |
| F001 | 1 | R/W overlay bit0, other bits read 0 |
| F002/F003 | 2 | RO bank count low/high: 80 00 for 128, 00 01 for 256 |

Bank offset = (bank index * 4096) + address[11:0]. Profile BANK_COUNT=128 initially; optional 256 via synthesis parameter. No bank wrapping. ROM is zero-padded to 32 KiB; the exact v2.3.1 release contains only a 4 KiB ROM, so upper ROM can be a constant zero for the first image; retain room to load a full 32 KiB in future. ROM and RAM never alias, even with overlays.

### Backing-store plan (physical PSRAM addresses in hex)

| Range | Capacity | Purpose |
|---|---:|---|
| 000000–00FFFF | 64 KiB | Logical fixed RAM backing (data RAM 8000–DFFF; program RAM 1000–7FFF only if relocated from BRAM) |
| 010000–01FFFF | 64 KiB | VDP VRAM |
| 020000–027FFF | 32 KiB | Optional expanded ROM image backing; initial resident ROM in BRAM |
| 028000–0FFFFF | 864 KiB | Reserved, not exposed |
| 100000–17FFFF | 512 KiB | Banks 0–127 |
| 180000–1FFFFF | 512 KiB | Optional banks 128–255 |
| 200000–7FFFFF | 6 MiB | Reserved |

Primary implementation: 4 KiB boot ROM and 28 KiB program RAM in block RAM to keep instruction fetches fast; fixed data/stack RAM, banks, VRAM in PSRAM. A small coherent data/stack cache is optional only after testing. No full frame buffer in internal BRAM. On FPGA 26 × 18 Kbit BSRAM blocks (58.5 KiB nominal); 8-bit byte arrays normally use ~2 KiB/block with unused parity bits. Approximate BRAM budget for ROM (2 blocks), program RAM (14), stereo sine LUT (1 block for one 1024×16 table), palette (1), sprite shadow (1), line buffers (2–3), SD buffers (1–2), input/audio/debug FIFOs (1–3) totals 23–27 blocks; not yet synthesized, potential oversubscription. If necessary relocate program RAM to PSRAM or pack small memories; preserve ABI. Do not assume BRAM capacity based only on raw bit sum.

### Physical memory transactions and arbitration

Each client issues {valid, write, addr[22:0], byte write data/byte mask, burst length, client tag}; adapter provides ready and ordered tagged responses {valid, last, data}. Internal native width and burst rules follow chosen PSRAM controller; byte-write support or coherent read-modify-write is mandatory. Limit max burst chunk (initial target 32 bytes, verify vendor IP minimum/legal length). Request priority:
1. Initialization exclusive before guest release.
2. Video deadline-critical requests while active (watermark/deadline scheduling).
3. CPU, including guest writes to VRAM, with bounded service.
4. Debug access when CPU halted (may be lower priority than scanout).
5. Prefetch/cache maintenance only with spare bandwidth.
Avoid permanent CPU starvation: budget video bytes per line; when margin sufficient grant CPU at burst boundaries. No CPU/VDP cache may lose writes; snoop/invalidate tile/pattern caches; maintain a coherent 512-byte sprite attribute shadow in BRAM, updated at the same guest write commit. Instrument max wait cycles, line buffer underruns, rendered lines, memory failures. For hardware video shortage, blank the affected line and increment a debug-visible diagnostic rather than overrun buffer; qualification requires zero underruns.

Cold initialization clears all guest-visible RAM, expansion RAM, VRAM, palettes; for v2.3.1 ROM, upper 28 KiB ROM reads zero. Warm reset preserves RAM, bank backing and VRAM/palette, resets overlay/bank and devices. Keep physical memory initialized on warm reset. SD sector buffer resets every guest reset. A memory-controller failure holds CPU in reset/hardware fault rather than executing uninitialized ROM overlay.

## 6. Clocking, clock domains and timing

| Clock / enable | Initial target | Implementation plan |
|---|---|---|
| clk_ref | 27 MHz | Board oscillator FPGA pin 52 |
| clk_sys | 27 MHz initial candidate | Logic, bus, timer, UART; increase if timing/bandwidth requires |
| cpu_slot_ce | Average 4 MHz | Fractional accumulator at 27 MHz: slots 6/7 fabric clocks; or exact integer divider if future clk_sys divisible by 4 MHz |
| tick_1us | 1 MHz | Divide 27 MHz by 27 or calibrated divider |
| tick_1ms | 1 kHz | Divide 1 MHz by 1000 |
| clk_pixel | 25.175 MHz reference, 25.2 MHz candidate | Video PLL + divider, verify legal PLL configuration and display lock |
| clk_tmds_5x | 125.875/126 MHz | Same video clock source, 5x DDR serialization; 251.75/252 Mbit/s per lane |
| clk_psram | IP-dependent | Second PLL reserved for PSRAM/controller clocks |
| audio LRCLK / BCLK | 48 kHz / 3.072 MHz | 32-bit-slot stereo, derive with low-jitter clock path if available; evaluate average-rate fractional divider only as bring-up path, check DAC jitter/timing |
| RP/debug UART | 115200 baud, 8N1 initially | Fractional divisor; negotiate faster only after link tests |
| SD SCK | <=400 kHz init, ~12 MHz initial data target | SPI clock enable; validate actual card and board |
| expansion I2C | 100 kHz | Open drain, timed clock/stretch timeout |
| expansion SPI | 125 kHz–several MHz | Programmable divisor |

Two PLLs constrain design. Prefer vendor example video clocking / serializer and generated PSRAM controller first, then lock the fabric frequency. No third PLL assumption. If audio BCLK jitter or frequency is unacceptable, qualify an independent audio oscillator/clock source on a dedicated, appropriately level-shifted input before PCB release. The nominal 4 MHz refers to average CPU slot rate, not guaranteed instructions or bus reads per microsecond.

CDC: async UART inputs two-flop synchronizers (oversampling after sync); debounced switch signals; GPIO sync then 1 MHz sampling; PSRAM requests/responses via vendor-supported CDC or asynchronous FIFOs with Gray-coded indices; VDP buffer ownership tokens and raster-event handshakes; stereo samples crossed via small async FIFO, never independent bit synchronizers on multi-bit words. Frame/scanline latch events synchronized to bus system clock; use explicit snapshot policy. Audio/VDP source/sink advances independent of CPU waits and debugger halt. A simulation-only deterministic scheduler matches the software reference tie-break order. Measure CDC crossing latency.

## 7. Reset and startup

- Hardware POR: FPGA configured; board clock present; assert local reset, wait validated PLL lock, initialize PSRAM, cold clear guest backing, initialize BRAM/default registers. Keep output benign (SD CS high, SPI CS high, GPIO inputs, I2C released, I2S quiet, video black).
- Deassert reset synchronously in each domain after its prerequisites. Start CPU reset-vector reads only when memory and boot ROM are ready. Keep debug communications usable while CPU held reset if reference clock exists.
- Front RESET: debounced active-low switch requests warm reset at a safe transaction boundary. Clear CPU/MMU/pending IRQ/device state, preserve RAM and VRAM as above; do not reconfigure FPGA or power cycle peripherals. Define explicit timeout to abort hung memory request and enter hardware fault if safe reset cannot complete.
- Front USER: active-low synchronized/debounced button, map to service NMI pulse (edge latched, no bounce/retrigger); use original board button S1 during bench bring-up. Do not rely on S2, which participates in JTAG selection.
- RP2040 restarts independently; detect link resync, clear stale key/gamepad state, report disconnected until new valid reports. FPGA warm reset triggers resync command or protocol handshake, not USB power-cycle by default.
- In-flight physical SD writes cannot be rolled back by reset; avoid reset/power removal while busy. Wait for in-flight write to finish or bounded timeout before warm reset when possible. Mark error on timeout, do not claim atomic filesystem updates.

## 8. Peripheral interfaces and MMIO compatibility

All documented reserved register reads FF/writes ignored unless the reference defines another value. Offsets below are relative to device base, little-endian. Implement the exact C# source masks, snapshots and W1C behavior.

| Base/range | Register contract | IRQ |
|---|---|---:|
| F100–F1FF VDP | 00 control, 01 vblank, 02 pending W1C, 03 IRQ enable, 04/05 VRAM address, 06 data auto increment, 07 increment selector, 08–0B scroll X/Y, 0C palette bank, 0D scanline, 0E compare, 10/11 palette pointer, 12 palette data autoincrement | 0 |
| F200–F2FF APU | Eight voices, selected voice shadow and live parameters per AudioDevice.cs; exact command snapshots, ADSR, waveform phase, mix and saturation | — |
| F300–F37F timers | Four counters stride 10h; CTRL, prescale, staged reload lo/hi, count snapshot lo/hi, status W1C, command; 40h–43h millisecond snapshot | 1–4 |
| F380–F3FF PIC | 00/01 RAW snapshot, 02/03 MASK, 04/05 ACTIVE snapshot, 06 priority (lowest active index or FF); no central EOI | CPU IRQ |
| F400–F4FF input | 00 keyboard data/pop, 01 status/W1C errors, 02 count, 03 control, 04 keyboard command write; 10–13 two pad snapshots, 14 pad status/W1C, 15 pad control | 5 |
| F500–F5FF SD | 00 command, 01 status/W1C, 02 control, 03 error, 04–07 LBA, 08–0B capacity | 6 |
| F600–F7FF SD | 512-byte sector buffer; masked while BUSY (read FF/write ignored) | — |
| F800–F8FF GPIO | 00 pin level, 01 output, 02 direction (1=out), 03 rising, 04 falling, 05 pending W1C, 06 IRQ mask | 7 |
| F900–F9FF | Proposed hardware-only SPI block | Poll |
| FA00–FAFF | Proposed hardware-only I2C block | Poll |
| FB00–FBFF | Proposed hardware-only UART block | Poll |
| FC00–FFFF | Reserved | — |

PIC raw bits 0..7 as listed; MASK resets zero, ACTIVE=RAW AND MASK; CPU IRQ level is OR(ACTIVE). IRQ service vector 0004 common, source pending cleared at its peripheral. NMI separate user/debug edge input. Timer input tick 1 MHz, prescale 1/10/100/1000/10000, expiration after COUNT+1 prescaled ticks, snapshot on low-byte read, high-byte reload commit; match periodically reloaded staged parameters and coalescing flags.

### 8.1 VDP details

320×240 logical, 640×480 physical, totals 800×525; active x<640/y<480, HSYNC active low x=656..751, VSYNC active low y=490..491. Reference dot clock 25.175 MHz = 59.94 Hz. 4bpp bitmap occupies 38400 bytes (0000–95FF), 512 8×8 patterns at 9600–D5FF (32 bytes/tile), 64×64 two-byte tilemap D600–F5FF, 64×8-byte sprite table F600–F7FF (VRAM offsets, distinct from CPU MMIO addresses), rest reserved. RGB444 palette 256 entries / 512 bytes. Even pixel high nibble, odd pixel low nibble. VDP controls/scroll/palette-bank latch at frame start, not mid-frame. VRAM/palette writes become visible to future logical scanlines; no full framebuffer copy. Select first 16 enabled overlapping sprites in index order; 17th sets overflow. Paint low priority sprites, front nonzero tile pixels, then high priority sprites; lowest sprite index wins within same priority; transparent sprite colour zero. Maintain per-line composition and exact clipping/flips.

Render with two 320×12-bit RGB line buffers + optional scratch front masks. Cache sprite descriptors in BRAM; fetch tilemap and pattern row bursts, reuse row bytes for pixels and scroll wrap. Target per logical scanline ~63.5 us (two physical scanlines). Worst-case unique source bytes estimate with sprite shadow: 41 entries ×2 + 41 tile rows ×4 + 16 sprite 16-pixel rows ×8 = 374 bytes (~5.9 MB/s), plus burst/random overhead, renderer cycles and CPU traffic. Bitmap 160 bytes + sprites. A one-line renderer/scanout pipeline introduces possible differences if guest writes at a boundary; specify logical event timeline and verify with raster tests. Where needed serialize VRAM MMIO commits around a snapshot or mark a documented narrow raster timing deviation; never silently promise emulator's instant scanline rendering on real PSRAM. Frame-start controls and overflow/compare/VBlank events must refer to the correct logical line. Output DVI-compatible TMDS on HDMI connector; no HDMI audio/CEC/HDCP. Test both 640×480 timings and monitor compatibility.

### 8.2 APU details

Preserve AudioDevice.cs eight voices × two operators, 24-bit phase accumulators, 1024-entry signed 16-bit sine LUT exactly from reference, shadow/live register state and command snapshot at next audio tick, ADSR linear interpolation and rounding, stereo pan/volume/mix saturation. Time-multiplex voice DSP arithmetic on one or a few multiplier pipelines, with fixed-point intermediate widths sufficient to avoid overflow. No general variable combinational divider (resource risk): design a sequential integer divider/interpolation accumulator that reproduces signed truncation, test against exact reference including zero-duration envelope transitions. Generate stereo sample before next 48 kHz tick (20.833 us, ~562 system clocks at 27 MHz). Validate full eight-voice workload, samples bit-for-bit in simulation. I2S Philips format, MSB one BCLK after LRCLK transition, signed 16-bit left-aligned into 32-bit slots, zero-pad 16 LSBs. DAC quiet until valid stream, hardware mute under reset if circuit supports. PCM5102A bare IC supply, charge-pump, filtering, unused/strap pins and analog layout per TI datasheet; dedicated clean 3.3 V rail and line output, not headphone load.

### 8.3 SD

Use onboard microSD socket SPI mode; command 1 initialize, 2 read sector, 3 write sector; BUSY/DONE/READY/ERROR and error codes exactly StorageDevice.cs. Commands while BUSY ignored; LBA locked; write requires control bit1 and writable medium. Card initialization CMD0/CMD8/ACMD41/CMD58, SDSC block length/address distinction (CMD16), CSD capacity and SDHC support, CMD17/CMD24 or equivalent; detect error tokens and card busy expiry, implement data-command CRC as required and validate read CRC if supported. Physical response latency varies; compare guest timeout in boot ROM, qualify real media first. Capacity reported in 512-byte sectors; qualify media up to 32 GiB initially, bigger cards explicitly deferred. No-media distinction via detect switch if present else init/response timeout detection. Raw v2.3.1 image written starting LBA0, not copied into a folder; boot metadata A8B1, font sector 58 header and 59–62 data, sector 63 marker, FAT32 partition LBA64. Keep partition image geometry; physical card may be larger. Use Studio image copy and external SD image writer, back up before raw writes. No concurrent host/guest writes.

### 8.4 Input bridge

Pico native USB full-speed host -> self-powered internal USB hub -> 4 protected Type-A host ports. Validate TinyUSB hub and HID keyboard/gamepad support including low-speed devices through hub; begin direct single-device bench test. Native Pico USB connector can serve the host link via correct board wiring/adapter; route no USB D+/D− through the FPGA. Keep separate PC debug link. RP2040 sends 3.3 V UART 115200 8N1. Reference frame A5, payload length 0..32, type, payload, CRC8 (poly 07, init 00, length+type+payload). Timeout 20 ms between bytes. Type 01 scan set 2 bytes (1–32); 02 pad index 0/1 + low state + high nibble + connected; 03 keyboard connected flag; 04 error; 11 command result. Propose FPGA-to-Pico type 10 one-byte keyboard command, type 12 resync request (zero-length); these reverse-direction types are new and require bridge firmware tests. Maintain keyboard command replies/make-break and LED control, 32-byte FIFO and error masks, 100 ms command timeout, gamepad snapshot every 4 ms. Mouse physically supported by hub but no native guest protocol in v2.3.1: leave unexposed in this revision. Pico powered by protected VSYS path; hub downstream VBUS separately current-limited; prevent backfeed through Pico and PC programming USB.

### 8.5 Expansion register proposals (hardware only, subject to RTL validation)

Keep base pages F900, FA00, FB00. All three are nonblocking, polled devices; no new PIC sources. Proposed common status BUSY bit0, DONE bit1, ERROR bit2; W1C DONE/ERROR; reserved bits zero. Additional status bits as below. Reset disables bus outputs or idle safe state.
- SPI F900+00 CTRL: enable bit0, CPOL bit1, CPHA bit2, LSB-first bit3, manual CS assert bit4 (active low physical); +01 STATUS; +02 divisor low, +03 divisor high (commit, clamp >=2); +04 TX write starts one 8-bit transfer if enabled/idle, +05 RX read (last received); +06 error code. Frequency = clk_sys/(2×divisor), configure only while idle. One CS master only, no sharing with SD.
- I2C FA00+00 CTRL enable bit0; +01 STATUS (add bit3 last RX ACK=1), +02/+03 half-period divider; +04 command 1 START, 2 STOP, 3 WRITE byte, 4 READ+ACK, 5 READ+NACK, 6 RECOVER (9 SCL pulses then STOP if safe); +05 TX, +06 RX, +07 error reason (NACK/stretch timeout/bus stuck/arbitration). Open-drain SDA/SCL, sample real SCL to support stretching; active master only, initial 100 kHz. Chain repeated START for register reads. Shared DS3231 (0x68), 24LC256 (0x50 with address straps low), expansion I2C; pull-up only once as practical (start 4.7k to 3.3 V, verify capacitance/rise time); EEPROM WP strap, no charging of CR2032.
- UART FB00+00 CTRL enable bit0; +01 STATUS (bit0 TX busy, bit1 RX available, bit2 sticky error, bit3 TX space); +02/+03 baud divisor, commit high (baud=clk_sys/(16×divisor), min1); +04 TX write enqueue, +05 RX read pops or zero if empty, +06 RX count, +07 error code (overflow/framing). Fixed 8N1, 16-byte TX/RX FIFOs initial, W1C errors. Debug and bridge UARTs separate.
These extensions use reserved pages only; keep disabled in baseline simulation profile. Their exact register ABI will be frozen when RTL tests validate functionality.

## 9. Debug and upload interface

Use BL702 onboard USB-UART for runtime debug and onboard JTAG for FPGA configuration (separate responsibilities). Prefer standalone PC CLI as initial implementation so frozen Studio remains intact. One instruction-boundary hardware breakpoint comparator; optional address watchpoint later. HALT stops at safe boundary without changing guest HALT flag; STEP executes one reference boundary event (retired instruction, interrupt entry, wait/fault), returns event and coherent post-state. Resume ignores just-hit breakpoint for one boundary. Expose CPU regs, PC/SP/status/mode, bank/overlay, counters and fault cause; peek MMIO by default. Register/memory edits only while halted. Debug writes to ROM forbidden; no accidental side-effectful reads. Physical bank and VRAM access via dedicated ports; arbitrate coherently. Use explicit MMIO_WRITE or architected side-effectful read commands only when requested. Upload by chunks with checksums, verify readback before setting PC/resuming, never overwrite ROM or MMIO accidentally. A8X normally loaded by BIOS/shell from disk; direct uploader initially uses built RAM binaries with explicit address plus entry, or a separately validated A8X loader.

Proposed serial packet: 55 AA sync, protocol version 01, command u8, sequence u8, payload length u16 LE (0..256), payload, CRC16-CCITT-FALSE (poly 1021, init FFFF; covers version through payload, little-endian stored). Response same sequence and command OR80h with first payload byte status; status 0 OK, 1 invalid, 2 busy, 3 halt required, 4 address/permission, 5 device fault, 6 unsupported. Only one outstanding PC request; retry identical sequence+request returns cached response, no repeated write side effect. Reject malformed/long frames, inter-byte timeout 100 ms; reply timeout by command, upload chunks <=240 bytes.

| Command | ID | Request and reply (all multi-byte LE) |
|---|---:|---|
| INFO | 01 | No args; capability flags, protocol/build ID, memory-bank count |
| HALT | 02 | No args; returns stop reason and PC |
| RESUME | 03 | No args; ACK before execution |
| STEP | 04 | No args; returns boundary kind and PC |
| RESET | 05 | Mode=0 warm; ACK and reset status, halt after vector read |
| REGS_READ | 06 | Post-state snapshot R0..R7, PC, SP, flags, mode, bank, overlay |
| REGS_WRITE | 07 | Same layout; validated fields; halted only |
| MEM_READ | 08 | Space u8, address u24, length u8; read bytes |
| MEM_WRITE | 09 | Space u8, address u24, length u8, bytes; halted |
| BREAKPOINT | 0A | Enabled u8, PC u16 |
| STATUS | 0B | Running/stopped, fault, CPU slots, waits, video underruns, memory ready |
| MMIO_WRITE | 0C | Logical MMIO address u16, data byte; halted, explicit side effect |
| MMIO_READ_EFFECT | 0D | Logical MMIO address u16; halted, explicit side effect |

Spaces: 0 logical (read is peek; normal RAM writes only), 1 expansion physical offset < configured capacity, 2 VRAM offset <65536, 3 fixed physical RAM logical backing offsets 1000–DFFF. Reject overflow/boundary crossings, writes to unmapped ranges and writes across MMIO. Warm reset and halt must keep debug link operational. Hardware debugger cannot freeze external real time: timer/video/audio/USB/SD continue normally when halted; mask/inspect requested status coherently. Simulation can offer exact virtual-time pause separately. Do not advertise physical debugger integration into frozen Studio until validated.

## 10. Board pin allocation (candidate for actual Nano 9K revision)

**Numbers below are FPGA QN88 package / Sipeed net-label numbers, not physical header row positions.** All selection requires continuity check against the delivered module's actual labelled header and official schematic. Do not generate manufacturing PCB from this table alone. Reserve HDMI/TF/flash/programmer pins, use no RGB or SPI LCD. Onboard 27MHz input pin52; BL702 debug FPGA TX17/RX18. HDMI pair assignment D0=71/70, D1=73/72, D2=75/74, CLK=69/68. SD SCK36/MOSI37/CS38/MISO39. SPI configuration flash 59–62 reserved, never treat as expansion. Onboard LEDs 10,11,13,14,15,16 (1.8V bank, polarity verify). S1 pin3 bench switch; S2 pin4 reserved JTAG selection.

### Carrier signal plan

| Signal | FPGA pin | Direction | I/O voltage |
|---|---:|---|---|
| GPIO0–5 | 25,26,27,28,29,30 | Bidir | 3.3 V |
| GPIO6–7 | 33,34 | Bidir | 3.3 V |
| EXP_SPI SCK / MOSI / MISO / CSn | 35,40,41,42 | O/O/I/O | 3.3 V |
| I2C SDA / SCL | 51,53 | Open drain I/O | 3.3 V |
| EXP_UART TX / RX | 54,55 | O/I | 3.3 V |
| PICO_UART TX / RX | 56,57 | O/I | 3.3 V |
| I2S BCLK / LRCLK / DATA | 63,76,77 | O/O/O | 3.3 V |
| RESETn / USERn | 79,80 | In | 1.8 V only |
| Spare bank3 | 81–86 | NC initially | 1.8 V only |

21 dedicated 3.3 V signals + 2 low-voltage inputs. Match direction from FPGA perspective (FPGA TX to Pico RX). For RESETn/USERn, use debounced ground-switch inputs with FPGA 1.8V pull-up and appropriate series/ESD components, or validated 1.8V level translation; never pull to 3.3V. Front power LED driven from protected main rail; activity/debug LEDs initially use onboard programmable LEDs with light pipes (or translated spare low-voltage outputs). No LCD concurrent with these signals. Leave unused pins high impedance. Keep HDMI and SD breakout nets electrically unconnected on carrier. Any need for additional ordinary 3.3V signal (e.g. external audio oscillator) triggers pin review and translation or tradeoff; do not silently repurpose guest GPIO. Final placement constraints must use actual Gowin part/package, board revision and valid I/O standards. Bind differential pairs through vendor primitives; do not declare single-ended 3.3V outputs on TMDS.

### Expansion header 2×12, keyed/polarized if practical

| Odd | Signal | Even | Signal |
|---:|---|---:|---|
| 1 | 3V3 | 2 | 5V |
| 3 | GND | 4 | GND |
| 5 | GPIO0 | 6 | GPIO1 |
| 7 | GPIO2 | 8 | GPIO3 |
| 9 | GPIO4 | 10 | GPIO5 |
| 11 | GPIO6 | 12 | GPIO7 |
| 13 | GND | 14 | GND |
| 15 | SPI_MOSI | 16 | SPI_MISO |
| 17 | SPI_SCK | 18 | SPI_CSn |
| 19 | I2C_SDA | 20 | I2C_SCL |
| 21 | UART_TX | 22 | UART_RX |
| 23 | 3V3 | 24 | 5V |

Power outputs are regulated and protected with specified current budgets; 5 V power pins are not logic-level compatible. No pin claims until mechanical orientation verified.

## 11. Carrier and power topology

5 V regulated 4 A external certified adapter; check actual polarity, connector and cable rating, input fuse/eFuse, reverse protection, bulk/decoupling and master power switch. Tang power per board's documented input path; Pico via protected VSYS path; do not connect 5V to either module's 3V3 output. USB hub VBUS current-limited per port or verified grouped protection, ESD arrays at connectors, avoid backfeeding PC through BL702 USB-C and Pico USB host path (use power ORing or isolation jumpers if board does not isolate). Digital regulated 3.3 V for peripheral chips; separate low-noise audio rail; no paralleling onboard regulator outputs. Hub controller and its clock/power support circuit to be selected by schematic review; verify USB full/low-speed hub operation with Pico. Four Type-A ports, HDMI and SD socket remain on Nano; user-accessible enclosure openings, reset/user switch, power/activity/debug LEDs, 3.5 mm stereo line-level DAC output, socketed 24LC256, DS3231 bare with CR2032 and PCM5102A bare, socket both development boards. Continuous ground plane, short USB differential routes to stackup-specific 90-ohm target, no stubs, DAC charge-pump and analog decoupling close, maintain one solid reference plane, physical separation of noisy switchers/USB and analog output. Two-layer KiCad target, no fan pending thermal validation. Never release board on architecture-only information.

## 12. Implementation sequence and acceptance gates

| Milestone | Work and acceptance |
|---|---|
| H0 architecture | This spec, source fingerprints, provisional pin allocation; review outstanding decisions |
| H1 CPU RTL | All valid opcodes and invalid selectors; instruction-boundary differential traces against v2.3.1 C# core; exhaustive 8-bit ALU tests, directed 16-bit flags, wrap/stack/NMI nested tests |
| H2 bus/MMU/BRAM | Address-boundary sweep, 128/256 bank tests, ROM protection, warm/cold reset, randomized inserted wait states, no duplicate MMIO commit/peek side effects |
| H3 board proof | Synth/place/route exact Tang part; test oscillator, one PLL video color bars, second PLL + PSRAM memory BIST/classic walking 1/0 and randomized masked/burst accesses, BL702 serial |
| H4 VDP/APU | Golden screen hashes and sample vectors, tile/bitmap, sprite priorities/overflow, font/scroll, palette latches, timing counters; stress VDP+CPU+APU+SD; zero underruns and missed samples; HDMI display and DAC scope/line test |
| H5 peripherals | Timers/PIC, GPIO synchronizer, SD card init/read/write/timeouts, FAT32 disk clone and editor saved file readback; keyboard LEDs and 2 gamepads via USB hub; debug breakpoint/step/upload/readback |
| H6 integration | Boot unmodified v2.3.1 ROM + unmodified disk image to shell. HELP, extended font, directory and editor tests. Run existing SDK A8X, input/video/audio programs; compare with emulator. Test 4 MHz and actual wait measurements. |
| H7 schematic/layout | Final pin/voltage evidence, PLL and utilization, hub sample circuit, card socket access, power budget, USB backfeed, ERC/DRC, two-layer routing/thermal/mechanical review. Manufacture only after critical bench tests pass. |
| H8 bring-up | Power rail/current verification, one module at a time, programming, optional expansion tests, full system and enclosure validation. |

Design targets for synthesis: leave ~15–20% LUT headroom if possible, keep within 26 BSRAM and 20 DSPs, positive timing slack on every constrained clock and reviewed CDC. Those are targets, not measured results. Record resource/time data after each integration stage; if full design fails fit, optimize/repartition memory, time-share arithmetic and render lines; if still insufficient evaluate a larger FPGA before freezing carrier PCB. Do not sacrifice existing guest features silently. CPU frequency increases only after 4 MHz acceptance. Hardware is not yet implemented and no synthesis, timing, electrical compliance, or physical testing has been performed for this specification.

## 13. Open decision/verification register

1. Confirm real Nano 9K board revision and header continuity including actual power pin orientation; published net names and header illustrations must agree before CAD symbol/footprint freeze.
2. Select USB hub IC/module and Pico USB link mechanical arrangement; prove four target devices work concurrently and low-speed USB HID through hub.
3. Final Gowin PLL settings, PSRAM IP interface/clock, clock jitter and achievable memory bandwidth; optional audio oscillator if required.
4. Validate BRAM packing and complete utilization/timing; confirm 512 KiB bank profile and optional 1 MiB build.
5. Verify renderer's snapshot timing with existing raster demos; document any residual sub-scanline timing difference.
6. Confirm precise input reverse frames and debug protocol using standalone test tools. New expansion registers remain provisional until independently validated.
7. Confirm connector/supply, DAC output circuit, battery holder/no charging, EEPROM WP, and USB protection/thermal budget.
8. Obtain physical boards and execute H3–H6 prior to manufacturing decision.

## 14. Hardware source references

- Sipeed Tang Nano 9K official specifications and pinmap: https://wiki.sipeed.com/hardware/en/tang/Tang-Nano-9K/Nano-9K
- Sipeed schematic, Tang_Nano_9K_3672: https://dl.sipeed.com/TANG/Nano%209K/2_Schematic/Tang_Nano_9k_3672_Schematic.pdf
- Sipeed PicoTiny example (existing 640x480 video approach): https://github.com/sipeed/TangNano-9K-example/tree/main/picotiny
- HDMI pin constraints corroboration: https://github.com/hi631/tang-nano-9K/blob/master/NES/hdmi%2Ba/src/hdmi_t.cst
- Board-level pin voltage caution: https://learn.lushaylabs.com/getting-setup-with-the-tang-nano-9k/
- Component manufacturer datasheets for RP2040/Pico, PCM5102A, DS3231 and 24LC256 must be used at the detailed schematic stage.

**Next deliverable:** H1 synthesizable CPU RTL and differential test harness, with the H2 bus contract implemented alongside it. No Studio software files are changed by this specification.
