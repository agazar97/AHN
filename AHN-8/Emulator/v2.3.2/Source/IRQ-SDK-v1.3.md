# AHN-8 BIOS ABI 1.3 — full maskable IRQ dispatch

Studio v2.3.2 candidate, Step 0 of banked/overlay toolchain development. Based on the complete v2.3.1 release, not the partial IRQ.1 source archive. ISA, MMIO, compiler C ABI, application memory map and 16 original BIOS jump slots are unchanged. Existing non-IRQ applications keep their BSS base at 8010. ABI descriptor at 0F80 is 41 38 42 49 01 03 10 03; ahn8_bios_version() returns 0103. ROM length stays 4096. The reset vector remains 0208. Software INT and NMI still use the default RETI stub; they are distinct CPU mechanisms, not PIC sources.

## IRQ sources

PIC active is raw AND mask; there is no central EOI. Priority F386 reports the lowest active source number or FF when no source is active. One callback is dispatched per IRQ entry. If other sources remain pending, hardware enters IRQ again after RETI. A handler that leaves its source asserted can starve lower-priority sources: acknowledge or disable the cause promptly. Repeated timer expirations may coalesce; IRQ count is not a guaranteed wall-clock count.

| Index | Source | PIC mask | Acknowledge/service in new table mode |
|---:|---|---:|---|
| 0 | VDP | 01 | Read F102 pending, write handled W1C bits (VBlank, compare, overflow) |
| 1 | Timer 0 | 02 | Write 01 to F306 |
| 2 | Timer 1 | 04 | Write 01 to F316 |
| 3 | Timer 2 | 08 | Write 01 to F326 |
| 4 | Timer 3 | 10 | Write 01 to F336 |
| 5 | Keyboard / gamepads | 20 | Drain RX FIFO F400 as appropriate; clear keyboard errors in F401 and pad changes in F414 with W1C bits |
| 6 | SD storage | 40 | Read status F501/error F503, then clear handled DONE/ERROR bits (04/08) in F501 |
| 7 | GPIO | 80 | Read F805 and clear handled edge bits by writing W1C |

PIC mask low at F382, high F383 (sources 8–15 unimplemented). Peripheral IRQ enable must be configured separately. The dispatcher does not automatically clear device events in table mode: an input FIFO is level-triggered, and multiple sub-events may share a source. The handler owns acknowledgement.

## Table ABI and compatibility

Reserved word 800E/F:
- 0: no callback installed.
- 1000–7FFF: legacy IRQ.1 timer0 callback address. BIOS acknowledges timer0 before invoking it, as used by Solitaire 0.5.3–0.5.6. Other sources have no legacy handler.
- 8010–9FF0: address of an application-owned 16-byte table, eight little-endian 16-bit code addresses, ordered by source index. Zero entry means no handler. Table must stay allocated in fixed global RAM (BSS), never on C stack, expansion bank or overlay storage. Odd addresses work but aligned recommended.
- Other values or entries outside resident code 1000–7FFF: invalid.

Missing/invalid handlers cause **only the currently selected PIC bit** to be masked. New-mode unhandled device pending data is retained for diagnosis. Legacy mode pre-acknowledges timer0 even if its handler fails validation. A spurious external IRQ with priority FF returns without changing mask or pending data. There is no global IRQ shutdown on an unhandled source.

The BIOS saves RP0–RP3 and the expansion bank on the machine stack; CPU entry saves PC and status. It restores them before RETI. The dispatcher uses a synthetic return address and calls the handler with **RET**, not RETI. Machine stack at handler entry: 15 bytes including CPU frame and BIOS register/bank/return words. Handlers must balance their stack and return; never EI or RETI from the callback. Nested maskable IRQs are intentionally unsupported. Interrupt handlers can clobber working registers; do not rely on incoming RP3 as a C frame pointer. Expansion bank selection is restored, but the callback must own any bank data accessed. Never modify F001 (program mapping), the table pointer, the interrupted stack/frames or overwrite program code.

Handlers must be short, permanently resident ASM routines (not overlay-loaded code). **Ordinary C callback functions are not supported yet**: current C compiler does not implement function pointers/ISR frame isolation and RP3 can be transiently used by foreground assembly. Defer complex work to foreground C through volatile byte flags or queues. Shared peripherals (VDP pointer, FM voice select, SD state, keyboard FIFO) must have a single owner or explicit IRQ-safe serialization. Dispatcher preserves the bank register, not arbitrary peripheral latch state. No hardware protection against a malformed callback that jumps to data or corrupts stack.

## Foreground C SDK

All declarations are in ahn8.h. CPU controls are normal linked assembly wrappers; no new BIOS jump slots needed.

- ahn8_irq_disable() / ahn8_irq_enable(): explicit DI/EI; do not preserve previous I state. Use foreground only.
- ahn8_irq_mask(mask): set PIC mask 0–255 (reject larger values), not peripheral enable or CPU I.
- ahn8_irq_get_mask(): read PIC mask.
- ahn8_irq_install(table): require BIOS >= 0103, CPU IRQs disabled **by caller**, and PIC mask 0; validate address and all entries, publish table address or zero for uninstall. Return AHN8_OK, AHN8_INVALID (bad ABI/address/entry), or AHN8_BUSY (PIC not masked). A failed installation changes nothing. No new BSS inside the SDK.
- Source index constants AHN8_IRQ_VIDEO, AHN8_IRQ_TIMER0 ... AHN8_IRQ_GPIO and AHN8_IRQ_ALL (mask 255). For one mask bit use 1 << AHN8_IRQ_TIMER1, etc.

Example install sequence:
1. DI with ahn8_irq_disable(); ahn8_irq_mask(0).
2. Allocate static uint16_t handlers[8]; fill each callback address (ASM getter returns resident address).
3. Install; if failure, do not enable interrupts.
4. Configure peripheral enables and clear stale pending state; set PIC mask, then EI.
5. On shutdown DI, zero PIC mask, stop/mask enabled devices and clear local pending causes, uninstall with ahn8_irq_install((uint16_t*)0). Keep IRQ off during teardown.

examples/irq-timer-sdk.a8proj is a flat mixed project demonstrating Timer 1 (10 ms period) and a volatile RAM counter serviced by ASM, returning A5 after 10 callbacks. Build Boot/O3 and run. Return RP0=A5, timer stopped and PIC mask=0; no further callback. No changes to the compiler parser or C ABI.

## Lifecycle

ROM reset and successful staged handoff share cleanup: DI, clear both PIC masks and 800E/F, stop/ack all four timers, disable VDP, input, storage and GPIO local IRQs, clear pending latches, retain keyboard RX and queued bytes. This occurs before staged code overwrites the previous application. Storage IRQ/write control is reset; outstanding hardware transactions are not cancelled by this routine. App must finish its storage operation before launch. The fixed reset and launch addresses, boot diagnostics/BSS map and font-ready byte 800D are unchanged.

Boot IRQ diagnostics and SDK test instructions: see BUILD-AND-RELEASE-v2.3.2.md.
