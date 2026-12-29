# F09.6.2a — Gowin MMU declaration compatibility

F09.6.2 completed synthesis but reported EX3638/EX1998 for local_commit
and failed timing constraint binding with TA2003 on six audio CDC commands.
The local_commit net was first referenced in a program RAM instance before
its explicit declaration. Gowin implicitly declared it at that earlier
location and then reported it undriven. This is a genuine synthesis defect
even though permissive simulation elaboration accepted the original code.

## Fix
Move the response_available and local_commit declarations and continuous
assignments above the first RAM port connection that uses them. Equations
are unchanged. Only ahn8_mmu.v changes in RTL. All other RTL, encrypted IP,
physical constraints and timing constraints are inherited byte-for-byte.
There are no new keep attributes or timing exceptions.

Missing audio register names may be a consequence of the erroneous
elaboration and subsequent optimization; this is not proven. The Gowin
Education netlist from F09.6.1 is encrypted, so its mapped register names
cannot be independently inspected with the local open-source tools.
The six SDC commands are deliberately retained to avoid masking a broken
audio CDC or bypassing a required timing bound.

## Validation
See validation/F0962a/RESULTS.txt. Historical validation/F0962 and earlier
directories are retained for comparison, not new physical results.
The hotfix includes a source-order guard and strict no-implicit-net
elaboration/driver check using the production memory-system parameters.

## Gowin acceptance
1. Open AHN8_F09_6_2a.gprj from a fresh extraction. Clean & Rerun All.
2. Synthesis: no implicit or undriven local_commit warnings.
3. P&R: all existing SDC constraints resolve, including audio CDC.
4. Check device fit, worst setup/hold/recovery/removal slack, total
   violations and resource counts against the F09.6.1 routed baseline.
5. If any TA2003 remains, send the complete synthesis log, synthesis
   report, and timing/constraint or netlist-viewer register names for
   audio_link (a report archive is helpful). Do not remove its constraints.

No Gowin P&R or board validation is claimed. F09.6.1 remains the known
routed fallback until this candidate passes the vendor build.
