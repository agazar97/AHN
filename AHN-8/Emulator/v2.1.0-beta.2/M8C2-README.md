# AHN-8 Studio 2.1.0-alpha.2 / M8C.2
Resident ROM v1.1 adds BIOS ABI 1.0; A8B1 v1 boot protocol unchanged. 
- Select **BIOS · C SDK dashboard**, Run. Mount examples/ahn8-bios-demo.img manually if another image is already mounted. Arrow keys move the sprite, Z plays a tone and increments the GPIO latch, Enter/Start reboots.
- C SDK header: runtime/include/ahn8.h. Native C HAL: runtime/src/ahn8_hal.c. Fixed absolute symbols: runtime/src/ahn8_bios.asm, generated alongside examples/boot-rom.asm from firmware/bios-api.json.
- Studio **Build SD** exports a new image from C source or a C project. It does not load it, overwrite, change mounted media, or provide SD-stage C source debugging. Normal Build remains standalone. Use the Boot computer example and Storage to mount the result read-only; Reset then Run.
- CLI: Ahn8.Cli.exe build --boot examples/bios-dashboard.c -o stage.bin; Ahn8.Cli.exe pack-boot stage.bin -o my-boot.img.
- Specification: M8C2-BIOS-SPEC.md and docs/AHN-8_BIOS_SDK_Reference_Manual_v1.0.pdf. Boot protocol reference from M8C.1 remains applicable; its old reserved ROM area is extended as documented in the BIOS spec.
- Development release: portable Windows x64 cross-publish, no new installer, native Windows/FPGA not tested. No filesystem or OS yet.
