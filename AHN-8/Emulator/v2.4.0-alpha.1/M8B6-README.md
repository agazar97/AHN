# AHN-8 Studio 2.0.0-alpha.6 — Virtual SD storage
Development release implementing chapter 8 of the AHN-8 Computer Architecture Reference Manual v1.0.
The CPU ISA, compiler ABI, existing programs, VDP 320×240 logical resolution and 640×480 target signal are unchanged. This is a portable Windows x64 alpha, not a replacement for the stable v1.0.0 installer.

## What's new
- Virtual SDHC-style block controller at F500–F5FF and the separate 512-byte buffer at F600–F7FF.
- Flat, sector-aligned image files (1 sector to 32 GiB); read-only mount by default. Create a new blank disk without truncating an existing file.
- INIT, READ and WRITE commands, 32-bit LBA/capacity, sector buffer snapshots, explicit guest and host write permissions, interrupt source 6 and independent completion/error W1C bits.
- Virtual-time completion deadlines, deterministic next-command error injection, busy access masks and reset/eject cancellation.
- Storage inspector: mount, create, eject, safely choose writable mode, inspect status/LBA/capacity, configure latency/error injection, inspect actual 512-byte buffer with hex and ASCII.
- CLI flags `--disk IMAGE`, `--disk-write`, debugger `storage`, `eject`, `storagefault timeout|io|off`.
- Read-only Assembly/C storage demos and example disk image; ION SENTINEL included as a built-in runnable guest example.

## Quick start (Windows)
1. Extract the complete Windows x64 ZIP. Run `Ahn8.Studio.exe` with the rest of the extracted files in the same folder. The .NET runtime is included; no SDK is required.
2. Select **ASM · Storage probe** in Examples. It switches to Computer profile and opens Storage.
3. Choose **Mount image…**, leaving **Mount writable** unchecked. Select the included `examples/storage-demo.img` (16 KiB, 32 sectors). For a blank card use Create and mount and a new filename; if you need writes, mount an explicit writable copy rather than your original data.
4. Select Full speed and Run. After HALT, status is 06 (READY + DONE), LBA is 0, the capacity is 32 sectors, and the buffer starts with ASCII `AHN-8 STORAGE DEMO / SECTOR ZERO`.
5. RAM 8000 = error (00), 8001 = status (06), 8002–8005 = sector count (20 00 00 00), 8006 = sum modulo 256 (F5), 8010–820F = entire sector zero.
6. **C · Storage read** performs the same non-destructive operation and returns 245 (0xF5) for the sample disk, or negative controller error on failure. The selected image remains mounted across warm reset and source rebuilds in Computer mode; firmware must INIT again. Selecting CPU-only mode ejects it.
7. For game play: choose **ASM · Ion Sentinel**, enable audio, use Full speed with 4 MHz pacing, Run, focus Video (capture is pre-enabled), and press Enter. Arrows move; Z/X/Space fire; Enter restarts after game over.

## Registers
| CPU address | Register | Meaning |
|---|---|---|
| F500 | CMD (W) | 01 INIT, 02 READ, 03 WRITE; commands ignored while busy |
| F501 | STATUS (R/W1C) | 0 busy (RO), 1 ready (RO), 2 completion (W1C), 3 error (W1C) |
| F502 | CTRL (RW) | 0 IRQ enable, 1 guest write permission; other bits zero |
| F503 | ERROR (R) | Last operation error; clears on accepted command |
| F504–F507 | LBA (RW) | Unsigned little-endian 32-bit staged sector index; ignored writes while busy |
| F508–F50B | CAPACITY (R) | Unsigned little-endian sector count, zero before successful INIT |
| F600–F7FF | BUFFER (RW) | 512 bytes, reads FF and ignores writes while busy |
Reserved register reads return FF; reserved writes ignored. Completion IRQ = (done OR error) AND CTRL bit 0, routed to PIC source 6, mask 0x40 at F382. Acknowledge locally by clearing bits 2/3 using STATUS W1C. A CPU interrupt-enabled HALT can wake on IRQ6.

| Error | Meaning |
|---|---|
| 00 | None |
| 01 | No image mounted / removal |
| 02 | Not initialized |
| 03 | Unsupported command |
| 04 | LBA out of range (LBA >= capacity) |
| 05 | Guest write permission not set or host image read-only |
| 06 | Timeout (requires reinit) |
| 07 | I/O failure |

Validation order: supported command, media, initialization, range, permissions. Valid command acceptance clears previous completion/error and latches LBA; WRITE snapshots all 512 bytes and captures permission. Control changes may change IRQ level but cannot revoke an already accepted write. READ atomically replaces buffer at successful completion. Validation errors complete after 1 µs; defaults INIT 10,000 µs, READ 1,000 µs, WRITE 5,000 µs, measured in 1 MHz virtual ticks, not UI wall time. Pause freezes completion. Configuration affects future accepted operations only. The timeout/I/O injection is applied to the next valid command, resets on guest reset or remount. A timeout invalidates capacity/ready.
Warm and cold guest reset cancel pending writes, clear buffer and controller state, retain the mounted image. Eject while busy cancels and reports no media; mounting another image while busy is refused. Reopening or switching Computer profile ejects only when leaving the profile; open image persists across programs while profile is retained.
Guest writes are persisted at successful completion to the selected writable image only. An injected error never touches the image. Genuine host I/O failure is reported; a best-effort sector rollback is attempted after a failed physical host write, but failure of the host filesystem or storage cannot be guaranteed transactional. Use a copy and eject before removing media.

## CLI
```powershell
.\Ahn8.Cli.exe run examples\storage-read.c --system --disk examples\storage-demo.img
.\Ahn8.Cli.exe debug examples\storage-probe.asm --system --disk examples\storage-demo.img
```
In the debugger: `run 500000`, `mem 8000 24`, `storage`, `quit`.
`--disk-write` explicitly allows the mounted image to be modified by a guest that also enables CTRL bit 1. Mount image is a local filesystem file selection only. No host directory or host filesystem API is exposed to the guest.

## Scope / compatibility
The image is raw block media, not a filesystem. FAT32 navigation, application loading, SDK and save-game filesystem support belong to M8C. GPIO and final system verification are still pending. No new ISA or VDP mode was introduced; enhanced native 640×480 is a later architecture proposal. The reference clock model remains functional, not FPGA cycle-verified.
See M8B6-VALIDATION.txt for actual managed tests, publish and examples. Native Windows audio, XInput, file dialogs and physical SD/FPGA acceptance still require target testing. The portable ZIP needs no installer. To rebuild with .NET 10 SDK and NuGet access, run Build-Alpha6.ps1.
