# AHN-8 Studio 2.1.0-alpha.1 — M8C.1
Native two-stage SD boot, no ISA changes. This is a portable development release, not a new installer.
- Select **ASM · Boot computer**, Run, view the System Online screen. Bundled media is auto-mounted read-only only if no image is already mounted. Enter in Video or Start on pad 1 reboots.
- To see recovery: Pause, Eject SD in Storage, Reset, Run. Mount examples/ahn8-boot-demo.img read-only and press Enter/Start to retry. Error classes/details are in the boot spec.
- Firmware source: examples/boot-rom.asm (4096-byte resident image), examples/boot-stage2.asm (RAM-linked stage 2). The disk contains only stage2 at LBA2 onward; resident code loads it using SD commands and CRC.
- The original games, C compiler, assembler, debugger and all M8B peripherals are preserved. No FAT32 or application loader yet.
- Boot Firmware Specification v1.0 is in docs; the authoritative editable Markdown is M8C1-BOOT-SPEC.md. The portable package includes the image packer tools/make_boot_disk.py; source package includes asset generators and build script Build-M8C1.ps1.
- Native Windows use is not verified by Linux cross-publish. FPGA electrical/cycle timing is not claimed.
