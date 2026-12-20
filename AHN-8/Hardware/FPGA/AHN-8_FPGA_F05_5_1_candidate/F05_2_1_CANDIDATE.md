# F05.2.1 experimental CPU optimization

Only CPU RTL changed: shared effective-address adder and two explicit writeback ports. No intentional instruction-cycle, ISA, bus, clock or peripheral changes. Original validation logs are historical F05.1 evidence, not tests of this candidate. No simulator or Gowin available in this environment; candidate is unverified. Run tools/run_tests.sh and all existing subsystem scripts, then synthesize and place/route AHN8_F05_2_1.gprj. Compare CPU hierarchy, total LE, CLS, BSRAM and timing against F05.1. Reject if regressions or no benefit.
