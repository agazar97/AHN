# AHN-8 Boot Firmware Specification v1.0
## M8C.1 / Studio v2.1.0-alpha.1

### 1. Scope and compatibility
The fixed resident firmware boots a second-stage image from the existing AHN-8 SD controller. All initialization, error handling, storage reads, RAM copies, CRC validation, VDP rendering and control transfers are native AHN-8 instructions. Studio only loads the resident ROM, mounts a file-backed sector image, and provides input/display, as for any previous Computer-profile program.

No changes to ISA v1.0, hardware addresses, C ABI, VDP, or existing standalone ROM loading. This is a raw-sector bootstrap, not FAT32, an OS, application format or BIOS API. In M8C.1 stage 2 is a native assembly demonstrator. BIOS/HAL, FAT32 and executable launching will be separate milestones. CRC detects accidental corruption, not authenticity.

### 2. Memory and vectors
| Address | Purpose |
|---|---|
| 0000–0001 | Reset vector, little-endian 0208 |
| 0002–0003 | NMI vector to resident RETI stub |
| 0004–0005 | IRQ vector to resident RETI stub |
| 0006–0205 | All 256 INT vectors to resident RETI stub |
| 0206–0207 | Reserved padding |
| 0208–0FFF | Resident loader, text renderer, data, font and padding |
| 1000–7FFF | Program ROM after hardware reset; writable program RAM after writing 1 to F001 |
| 8000–800F | Volatile boot diagnostics, described below |
| 8010–DFFF | Fixed RAM; left available to later firmware, subject to stack/ABI |
| E000–EFFF | 4 KiB expansion window; bank 0 selected during boot |
| F000–FFFF | Unchanged MMIO and reserved addresses |

The distributed resident ROM is exactly 4096 bytes. No stage2 program bytes are present in the resident ROM or host ROM extension. It runs from fixed ROM while it maps and writes program RAM. The full 28 KiB window is loadable: the final payload byte may be 7FFF, but never 8000. Reset maps program ROM; warm reset preserves RAM contents but the boot code clears the diagnostics before reuse. Existing CPU/Computer-profile debugger loading behavior remains available.

### 3. Versioned disk format A8B1
The demo image is a 64-sector, 32 KiB raw image, mounted read-only. Each sector is 512 bytes. LBA0 is zero-filled, reserved for later partition/boot metadata. LBA1 is the A8B1 header; LBA2 onward contains the payload. There is no filesystem or partition table in this demo. A future FAT32 volume can be placed in a non-overlapping region after the bootstrap sectors. Larger backing devices are allowed.

| Header offset | Size | Meaning / v1 validation |
|---|---:|---|
| 00–03 | 4 | ASCII A8B1 (41 38 42 31 hex) |
| 04 | 1 | Protocol version = 01 |
| 05 | 1 | Payload sector count N, 1–56 inclusive |
| 06–07 | 2 | Load address = 1000 hex, little-endian |
| 08–09 | 2 | Entry address = 1000 hex, little-endian |
| 0A–0B | 2 | Padded payload byte count = N × 512 (0200–7000 hex) |
| 0C–0D | 2 | CRC-16/CCITT-FALSE of the entire padded payload, little-endian |
| 0E–0F | 2 | Reserved flags = 0 |
| 10–1FF | 496 | Ignored by v1; generator zero-fills |

CRC parameters: poly 1021 hex, init FFFF hex, non-reflected, xorout 0000. Bytes processed in increasing sector and byte order; for each byte XOR into high CRC byte, shift left 8 times, XOR polynomial on prior bit 15 set. The generator pads the original image with zeros to a sector boundary and includes all padding in the CRC. The guest calculates CRC from each just-written RAM byte read back through the normal memory bus. Header bounds are validated before mapping writable program RAM. The loader never reads beyond the declared sector count, and never executes unverified bytes.

### 4. Boot algorithm and interface
1. Reset entry 0208: DI, SETSP E000, bank 0, ROM mapping F001=0, PIC mask zero, VDP/storage IRQ disabled, APU disabled. Clear diagnostic scratch. Hardware reset itself resets all peripherals; software retry runs the documented initialization, not a full hardware reset.
2. Initialize tile video: scroll 0, three palettes, ASCII 32–90 font (tile ID equals ASCII code), 30 visible tile rows cleared, VDP enabled without sprites. Render boot banner.
3. Probe two fixed RAM scratch bytes with alternating pattern. Send SD INIT command (01 at F500), poll BUSY (F501 bit 0), require READY and DONE, reject ERROR; report controller error F503. Poll limit 65535 iterations per command prevents endless busy wait, in addition to controller timeout.
4. Read LBA1: stage LBA in F504–F507, READ command (02), wait for completion. Validate every v1 header field shown above. No program RAM mapping on invalid header.
5. Map RAM via F001=1 and probe the first two payload bytes. Read sectors LBA2 through LBA(1+N), copy exactly 512 bytes per sector from F600–F7FF to program RAM and update CRC from RAM readback. The pointer never crosses 7FFF on writes.
6. Compare CRC. On success phase=04, DI, SP=E000, PC=1000 via JMP. Bank 0, F001=1, PIC mask=0. Other registers and ALU flags are unspecified. Storage is initialized, still mounted with host permissions; VDP is in boot tile mode with font and palettes loaded. No BIOS calls or app ISR dispatch ABI is promised yet.
7. Stage2 example marks phase=05 on entry, clears and draws its own guest screen, reports actual expansion capacity via F003, sets phase=06, and polls pad 1 Start. Enter is mapped to Start by Studio when Video captures keyboard input. A complete press after release jumps to 0208 to boot again. Hardware Reset also restarts the fixed ROM.

### 5. Scratch diagnostics (volatile, not a general application ABI)
| Address | Size | Value |
|---|---:|---|
| 8000 | 1 | Phase: 00 startup, 01 video ready, 02 SD ready, 03 loading, 04 CRC verified, 05 stage2 entered, 06 stage2 screen online, E0 recovery |
| 8001 | 1 | Error class (00 if none) |
| 8002 | 1 | Error detail |
| 8003 | 1 | Header payload sector count |
| 8004–8005 | 2 | Expected CRC (LE) |
| 8006–8007 | 2 | Running/final CRC (LE) |
| 8008–8009 | 2 | Next destination (LE; 8000 valid as one-past final maximum) |
| 800A | 1 | Next LBA (58 maximum one-past) |
| 800B | 1 | Sectors remaining |
| 800C–800F | 4 | Scratch / reserved |

### 6. Recovery
Any error prevents transfer to 1000 and restores program ROM mapping (F001=0). The screen displays error class and detail in HEX, plus a short description. The CPU polls pad Start; wait for release and a new press, then restart ROM initialization. Mount a valid read-only image, or use hardware Reset. The system never writes the SD image. A very long software timeout can leave the controller busy; wait for it to complete, eject the image or use Reset before retrying. Partial RAM data from a failed boot is not executed and can remain visible only in physical RAM inspection.

| Error class | Meaning | Detail |
|---|---|---|
| 01 | SD initialization failed | Controller error or software status |
| 02 | Boot header read failed | Controller error or software status |
| 03 | Invalid boot header | 00 |
| 04 | Payload sector read failed | Controller error or software status |
| 05 | CRC mismatch | 00 |
| 06 | RAM probe failed | 01 fixed RAM, 02 program RAM |

Existing SD errors: 01 no media, 02 not initialized, 03 unsupported, 04 range, 05 write protected, 06 timeout, 07 I/O. Boot-specific 80 is exhausted software poll limit, 81 unexpected completion. RAM probes are basic functional checks only, not a comprehensive RAM or FPGA electrical test; severe RAM failure may prevent recovery diagnostics.

### 7. Studio workflow and reproducibility
Select **ASM · Boot computer** in Examples. Studio selects Computer mode, loads the ROM, and mounts the bundled examples/ahn8-boot-demo.img read-only if no image is currently mounted. An existing image is retained, never silently replaced. Video (keyboard capture), Storage and System monitor open automatically. Click Run; stage2 shows SYSTEM ONLINE. Press Enter in Video or Start on pad 1 to reboot. To see recovery, pause, eject SD in Storage, Reset, Run. Mount the demo image read-only and press Enter/Start. No app loader or filesystem yet.

The source editor shows the resident ROM; the disassembly follows the real CPU into RAM. Stage2 labels are available from the separately assembled source, not automatically merged into debugger source mappings in this alpha.

Source generation (Python 3; no dependencies) and official toolchain:
```powershell
python tools/make_boot_rom.py
python tools/make_stage2.py
.\Ahn8.Cli.exe assemble examples\boot-rom.asm -o examples\boot-rom.bin
.\Ahn8.Cli.exe assemble examples\boot-stage2.asm -o examples\boot-stage2.bin
python tools/make_boot_disk.py examples/boot-stage2.bin my-boot.img
.\Ahn8.Cli.exe debug examples\boot-rom.bin --system --disk my-boot.img
```
In the CLI debugger: run 200000, mem 8000 16, map, quit. The demonstration polls for input, so a finite step limit is expected, not a crash. The stage2 assembler produces a zero-filled 0000–0FFF prefix because its origin is 1000; the packer strips that prefix, refuses other layouts or oversized images, and opens a new output file exclusively (never overwrites). Use a new filename. The prebuilt stage2 has two sectors including padding.

### 8. Acceptance
The managed test runs the real official assembled machine code and verifies both RAM profiles, complete RAM bytes and CRC, ROM preservation, VDP stage2 text, read-only media, software and hardware reboot, no-media recovery and retry, nine invalid header cases, CRC mismatch, short images, injected SD timeout and I/O faults, bounded busy timeout, and maximum 56-sector image. Studio tests exercise the built-in example, automatic media mount and inspector opening, RAM handoff and Pause. No host firmware injection, storage filesystem, hardware timing or native Windows execution is assumed. The alpha is a portable Windows x64 build; the stable v2.0.0 installer remains separate.
