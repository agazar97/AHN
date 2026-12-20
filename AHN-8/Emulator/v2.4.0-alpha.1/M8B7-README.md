# AHN-8 Studio 2.0.0-beta.1 — complete functional computer model
M8B.7 implements the final GPIO subsystem and integrates the previously released computer devices. This portable beta preserves the AHN-8 ISA v1.0, C ABI, object and project formats, 320×240 logical VDP and 640×480 target video signal.

## Quick start
1. Extract the complete Windows x64 ZIP and run Ahn8.Studio.exe. The runtime is included; no SDK is required.
2. Select **ASM · GPIO panel** in Examples. Studio selects Computer mode and opens GPIO and System.
3. Press Run. The guest sets P0–P3 as inputs and P4–P7 as outputs, enables IRQ7 and sleeps in HALT between edges.
4. Toggle **High** on P0 and P2. The corresponding output lamps P4 and P6 illuminate: IN=55, OUT=50, DIR=F0. RAM at 8000 holds the interrupt count, 8001 the sampled lower nibble, 8002 the last acknowledged pending bits.
5. Try **C · GPIO mirror** for a polling-based version. Pause freezes virtual samples and guest execution. Reset returns GPIO to all inputs, cleared latches and masks.
6. Open **System** from the Computer toolbar: inspect CPU registers, memory map, all PIC sources, VDP, APU, input, storage and GPIO together. Inspect buttons open the corresponding detailed windows. The HALT continuation checkbox lets peripherals advance during a terminal HALT for inspection; Pause always freezes virtual time.

## GPIO programmer's reference
Eight bidirectional digital pins at F800–F8FF. Register offsets 07–FF read FF and ignore writes. All implemented registers reset to 00. Bit n represents pin Pn.

| Address | Register | Access | Meaning |
|---|---|---|---|
| F800 | IN | R | Sampled external levels on inputs, OUT latch on driven outputs |
| F801 | OUT | RW | Output latch; written values retained regardless of direction |
| F802 | DIR | RW | 1=output, 0=input/high impedance |
| F803 | RISE | RW | Rising-edge detection enable |
| F804 | FALL | RW | Falling-edge detection enable |
| F805 | PENDING | R/W1C | Sticky enabled edge flags; write 1 to clear corresponding flags |
| F806 | MASK | RW | Local interrupt mask, independent of edge enables |

IRQ7 asserts whenever PENDING & MASK is nonzero; PIC mask bit 7 at F382 enables delivery to CPU. Flags latch even with the interrupt mask off. Edges occur on sampled inputs only; output latch changes do not generate GPIO interrupts. First sample after a direction change suppresses edges for affected pins. External reports do not advance virtual time. Reference implementation samples at 1 MHz, after the storage tick when timestamps coincide; accepted CPU writes precede simultaneous device events. This reference sampling choice is not an electrical synchronization or FPGA timing guarantee. Reset clears external reports and sampled levels as well as register state.

## Memory configuration
Default is 128 × 4 KiB = 512 KiB expansion RAM. The System Monitor also offers 256 × 4 KiB = 1 MiB. Select the profile and acknowledge the cold-boot confirmation. Studio stops execution, closes peripheral inspectors, discards RAM/VRAM, ejects the mounted image (without deleting it) and boots the current loaded ROM. Existing completed disk writes remain persisted. Source/project and breakpoints are retained, and the physical bank debugger can inspect all configured banks, including FF in the 1 MiB profile. The selection is retained for this Studio session, not across launches. The CPU still sees a 64 KiB address space and a single 4 KiB window at E000–EFFF. The 1 MiB figure is banked expansion, not linearly addressed RAM or a commitment to a specific FPGA's internal memory capacity.

## CLI
```powershell
.\Ahn8.Cli.exe debug examples\gpio-panel.asm --system --banks 256
```
At the prompt: `run 1000`, `gpio 05`, `run 1000`, `gpio`, `mem 8000 3`, `quit`.
`--banks 128|256` is only valid with --system. Debugger gpio without an argument inspects all GPIO state; with an argument it sets the external eight-bit report (hex). The guest receives it at the next virtual sample. No physical GPIO pins are driven by the emulator.

## Verification and limitations
The integrated guest ROM runs on both expansion sizes, exercises CPU memory, VDP, APU, all four timers, keyboard/gamepad, SD and GPIO, brings all eight IRQ sources up together and checks priority and acknowledgement. Earlier ISA, compiler, debugger, storage and game tests remain included. See M8B7-VALIDATION.txt for the actual results.
This is the functional architecture model, not an FPGA implementation or cycle-accurate physical bus model. The real-time clock cycle costs remain provisional. Electrical GPIO, native Windows device behavior and FPGA timing/capacity require target verification. The SD controller is raw block media; a boot firmware, filesystem and complete SDK remain future work (M8C). Native 640×480 logical graphics is not part of this release.
The stable v1 installer and older alpha references are historical. Rebuild the beta with Build-Beta1.ps1, .NET 10 SDK and NuGet access. The beta is portable, not an installer.
