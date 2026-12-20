# AHN-8 Studio 2.0.0-alpha.5 — Input subsystem

Development release implementing chapter 7 of the AHN-8 Computer Architecture
Reference Manual v1.0. ISA, existing program images, compiler ABI, memory map,
and project formats remain unchanged. The portable Windows x64 package includes
the Desktop application, CLI, runtime, original examples and technical documents.

## Input register reference

| Address | Register | Access / reset | Meaning |
|---|---|---|---|
| F400 | KBD_DATA | R / 00 | Pop oldest FIFO byte, or 00 when empty. Debugger peek never pops. |
| F401 | KBD_STATUS | R/W1C / 10 | bit 0 not empty; 1 full; 2 overflow W1C; 3 error W1C; 4 TX ready; 5 connected. |
| F402 | KBD_COUNT | R / 00 | Number of bytes queued, 0–32. |
| F403 | KBD_CTRL | RW / 04 | bit 0 RX IRQ enable; 1 error IRQ enable; 2 RX enable. |
| F404 | KBD_TX | W | Accepted only when TX ready; busy writes are discarded and set error. |
| F410–F411 | PAD1_STATE | R / 0000 | Pad 1, pressed-active-high bits. Read low byte to snapshot until high read. |
| F412–F413 | PAD2_STATE | R / 0000 | Pad 2, independent snapshot. |
| F414 | PAD_STATUS | R/W1C / 00 | Bits 0/1 change flags W1C, 4/5 respective sampled connection state RO. |
| F415 | PAD_CTRL | RW / 00 | Bits 0/1 respectively enable pad change IRQ. |

All other offsets in F400–F4FF read FF and ignore writes. The FIFO drops newest
bytes on overflow, preserves already queued bytes when RX is disabled, and only
guest W1C writes clear errors. Low-byte pad reads latch the corresponding word;
high-byte reads release that latch. Peeking is always live, side-effect-free.
Pad reports are sampled at **250 Hz of virtual time**, including an eligible
hardware HALT; debugger Pause freezes virtual sampling. Event set wins a W1C
write accepted at the same tick.

Pad bit order: B, Y, Select, Start, Up, Down, Left, Right, A, X, L, R.
Bits 12–15 are zero. Disconnect clears state on the next poll and sets change.
PIC source 5 is the OR of enabled keyboard RX, enabled keyboard error/overflow,
and enabled pad changes. Service/acknowledge the underlying source, not the PIC.
Source 5 can wake an IRQ-enabled HALT. CPU uses its existing IRQ vector.

## Keyboard and controller behavior

- Host physical keys map through USB HID usage IDs to scan-code set 2 make/break
  bytes (including E0 extended keys, PrintScreen and Pause). No synthesized
  typematic repeat, text/layout conversion or unsupported HID usages.
- Local bridge handles ED (LED state), F0 (query/set 2), F4/F5 (scan enable/disable),
  FF (reset), EE (echo). Replies are inserted into the same 32-byte FIFO and obey
  RX enable. The functional local bridge completes accepted commands at the next
  1 ms virtual tick; TX remains busy until completion. Rejected commands reply FE
  and set error. A disconnected keyboard rejects local commands.
- External mode can disable automatic reply handling and complete through
  transport status. Timeout after 100 virtual millisecond ticks releases TX and
  sets error. This is millisecond-resolution functional timing, not wire timing.
- The optional InputBridgeProtocol provides A5/LEN/TYPE/payload/CRC-8 framing,
  payload validation, CRC rejection, 20 ms inter-byte timeout and resynchronization
  for future hardware bridge work. It accepts caller-supplied monotonic millisecond
  timestamps, and exposes Reset. It is not a USB host stack or UART electrical model.
- In Studio the host keyboard is logically attached by default. Reset clears
  guest input registers; host reannounces connections/latest pad reports, and
  releases stale keyboard-held state (press again after reset).
- Input inspector or Video preview can explicitly capture keys. The editor and
  text entry fields do not capture guest keys. Focus loss and capture disable
  release held keyboard and keyboard-mapped pad keys.
- Windows XInput 1.4 controller slots 1–2 are supported; face buttons map by label,
  D-pad/left stick map to directions, threshold +/-16384, Back/Start and shoulders
  map to Select/Start/L/R. Native polling is on a background thread (8 ms);
  UI transfers latest state to the guest approximately every display update.
  Logical device sampling remains 250 Hz, independent of host timing.
  Generic non-XInput HID controllers are not promised by this desktop release.
  Physical LEDs are not driven by guest keyboard commands; LEDs are modeled state.
- Two virtual pads can be connected independently; checkboxes hold/release
  buttons for deterministic debugging. Keyboard mapping and physical reports
  are ORed with virtual state. The guest observes only normalized 12-bit words.

## Play Input Quest

1. Extract the Windows ZIP and run Ahn8.Studio.exe inside AHN-8-Studio.
2. Select **ASM · Input Quest**. This switches to Computer profile and opens
   Input and Video windows. In Video, **Capture guest keys** is enabled.
3. Full speed targets 4 MHz. Run, then focus the Video window.
4. Move the blue pilot with arrow keys (keyboard + Pad 1 by default).
   Collect the green diamond at the start of the field. The amber pilot is Pad 2.
   A collectible relocates after collection; the score next to the player increments.
5. For two players, use XInput controllers or Input-window virtual button toggles.
   Optional: open Audio and Enable audio for a short FM collection sound.
6. Press Start + Select simultaneously on either pad to exit, or use Pause/Reset.
   On the keyboard that chord is Enter + Tab. The mode dropdown in Input selects
   keyboard-only, keyboard+Pad1/Pad2 or pad-only keyboard mapping.
7. For raw test injection, type hex bytes such as 1C F0 1C and select Inject.
   The live FIFO view is non-consuming; keyboard count and IRQ5 can be inspected
   while paused. Use Inject bridge error to test software recovery.

RAM addresses: 8000 last keyboard byte; 8001 byte count; 8002/3 blue x/y;
8004/5 amber x/y; 8006/7 target x/y; 8008/9 scores modulo 10; 800A frame flag;
800B frame counter. The guest uses actual VBlank and input IRQs, sprites,
keyboard FIFO, gamepad registers, tile map and FM audio; no host-side game logic.

### CLI debugging example

```text
Ahn8.Cli.exe debug examples\input-quest.asm --system
keyboard on
key e0 74
pad 1 0080
run 1000000
mem 8000 12
pad 1 000c
run 200000
input
quit
```

All input commands require the Computer profile. `pad 1 off` disconnects the
controller; the next virtual 250 Hz poll reflects it. Input inspection does not
consume the FIFO. Run is bounded by the requested number of CPU boundary events.

## Verification and release

See M8B5-VALIDATION.txt for actual managed tests, guest demo and build results.
Native Windows XInput and audio playback, physical USB/RP2040 bridge firmware,
electrical transport and FPGA timing are still hardware/platform acceptance work.
The original architecture and ISA manuals are included unchanged.

To rebuild, install .NET 10 SDK and run in the source directory:
```powershell
powershell -NoProfile -File .\Build-Alpha5.ps1
```
The wrapper builds and verifies the four managed suites, then publishes
self-contained Windows x64 Desktop and CLI. No new installer is produced.
