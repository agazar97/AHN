# F09.5.0a compatibility supplement

Wire protocol is unchanged from F09_5_0_PROTOCOL.md, including the
numeric INFO version 09 05 00 and capability FF. Project filename and
package version identify this physical-area candidate.

WRITE_REG has two qualified internal edges: preparation into existing
CPU operand registers (no architectural changes), followed by an atomic
architectural commit. Success ACK follows the commit, not preparation.
The internal preparation valid bit expires after one edge. If halt
qualification disappears before the commit, return 08 and do not write.
The private internal flags operation is not a new guest ISA opcode.
No guest instruction is fetched, and no retire event is generated.
All target ranges, readback verification and no-retry rules are unchanged.
