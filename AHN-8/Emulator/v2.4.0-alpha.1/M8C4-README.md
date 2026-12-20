# AHN-8 Studio 2.1.0-alpha.4 / M8C.4
Native keyboard-driven shell, constrained writable FAT32 SDK, persistent files.
1. Select **System · Native shell**, Run, focus Video and type HELP.
2. To create or change files safely, pause, open Storage, check **Mount writable**, select **Copy shell disk…**, then choose a new local filename. Reset and Run. The original template stays intact.
3. Try DIR, WRITE NOTE.TXT Hello AHN-8, TYPE NOTE.TXT, REN NOTE.TXT KEEP.TXT, RUN COLORS.A8X, and DEL KEEP.TXT. Programs return via their existing exit controls.
4. The shell can be rebuilt with `Ahn8.Cli.exe build --boot examples/system-shell.c -o shell.bin`, then `make-disk` on that linked binary with the desired A8X applications.
Existing boot ROM v1.2 and BIOS ABI 1.1 remain unchanged. The original boot, BIOS dashboard, and application launcher examples still work. Writable FAT32 support is restricted to the generated layout, one-sector root, new/removable files up to 512 bytes, SFNs and no overwrite. Rename normal files without altering their chain. Not journaled; check a working copy after failure or sudden power loss. Never mount important arbitrary media writable. See M8C4-SHELL-SPEC.md and docs/AHN-8_System_Shell_Writable_SDK_Reference_v1.0.pdf.
Portable self-contained Windows x64 cross-publish, no new installer, no native Windows/FPGA acceptance.
