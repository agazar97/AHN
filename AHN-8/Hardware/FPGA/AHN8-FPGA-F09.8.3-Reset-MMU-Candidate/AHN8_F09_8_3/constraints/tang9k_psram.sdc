# F03.4 baseline: no blanket clock-group exception.
# Development baseline only; vendor PHY recovery timing remains unresolved.
create_clock -name clk_27m -period 37.037 -waveform {0 18.5185} [get_ports {clk_27m}]
create_clock -name psram_phy -period 12.346 -waveform {0 6.173} [get_nets {memory_clk}]
create_clock -name psram_user -period 24.691 -waveform {0 12.3455} [get_nets {mem_clk}]

# Control: omit vendor PHY/user clock group to compare coverage.

# AHN-8 bundled-data handshakes: bounds retained from F.0.3.2.
set_max_delay -from [get_regs {core/mailbox/request_payload*}] -to [get_regs {core/mailbox/command*}] 15.000
set_false_path -hold -from [get_regs {core/mailbox/request_payload*}] -to [get_regs {core/mailbox/command*}]
set_max_delay -from [get_regs {core/mailbox/response_payload*}] -to [get_regs {core/mailbox/s_rsp*}] 15.000
set_false_path -hold -from [get_regs {core/mailbox/response_payload*}] -to [get_regs {core/mailbox/s_rsp*}]
set_max_delay -from [get_regs {core/mailbox/response_toggle_s0}] -to [get_regs {core/mailbox/rsp_sync_0_s0}] 10.000
set_false_path -hold -from [get_regs {core/mailbox/response_toggle_s0}] -to [get_regs {core/mailbox/rsp_sync_0_s0}]
