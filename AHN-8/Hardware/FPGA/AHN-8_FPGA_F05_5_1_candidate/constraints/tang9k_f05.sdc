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

# Second PLL: 27 MHz * 14/3 = 126 MHz. CLKDIV generates 25.2 MHz.
# The port source and explicit generated clocks keep the relationship visible.
create_generated_clock -name video_serial -source [get_ports {clk_27m}] -multiply_by 14 -divide_by 3 [get_pins {video_pll/rpll_inst/CLKOUT}]
create_generated_clock -name video_pixel -source [get_pins {video_pll/rpll_inst/CLKOUT}] -divide_by 5 [get_pins {video_div/CLKOUT}]

# F04.1 line snapshot: payload stable for an entire line, capture after
# two toggle synchronizer stages plus settle cycle. Check actual resolved
# source/destination paths in Gowin; do not globally cut either clock.
set_max_delay -from [get_regs {video/y_*}] -to [get_regs {raster_bridge/sys_line*}] 15.000
set_false_path -hold -from [get_regs {video/y_*}] -to [get_regs {raster_bridge/sys_line*}]
set_max_delay -from [get_regs {raster_bridge/line_toggle*}] -to [get_regs {raster_bridge/toggle_sync_0*}] 10.000
set_false_path -hold -from [get_regs {raster_bridge/line_toggle*}] -to [get_regs {raster_bridge/toggle_sync_0*}]
set_max_delay -from [get_regs {video_reset_pipe*}] -to [get_regs {raster_bridge/up_sync_0*}] 10.000
set_false_path -hold -from [get_regs {video_reset_pipe*}] -to [get_regs {raster_bridge/up_sync_0*}]

# Scanout completed-line tag, stable until the next publication, capture
# after two toggle sync stages + settle. RAM uses separate clock ports,
# not a combinational pixel data bus. Verify actual post-route names.
set_max_delay -from [get_regs {scanout/publish_tag*}] -to [get_regs {scanout/ready_tag*}] 15.000
set_false_path -hold -from [get_regs {scanout/publish_tag*}] -to [get_regs {scanout/ready_tag*}]
set_max_delay -from [get_regs {scanout/publish_toggle*}] -to [get_regs {scanout/pub_sync_0*}] 10.000
set_false_path -hold -from [get_regs {scanout/publish_toggle*}] -to [get_regs {scanout/pub_sync_0*}]

# F05.0: first-stage PSRAM initialization synchronization only.
set_max_delay -from [get_regs {core/engine/initialized_s2}] -to [get_regs {core/mailbox/init_sync_0_s0}] 15.000
set_false_path -hold -from [get_regs {core/engine/initialized_s2}] -to [get_regs {core/mailbox/init_sync_0_s0}]
# Audio bundled PCM stable until next response. 2FF toggle sync + until
# next frame boundary; only first-stage synchronizers have hold exception.
# Verify actual post-synthesis names and constraint resolution in Gowin.
set_max_delay -from [get_regs {audio_link/request_toggle*}] -to [get_regs {audio_link/req_sync_0*}] 15.000
set_false_path -hold -from [get_regs {audio_link/request_toggle*}] -to [get_regs {audio_link/req_sync_0*}]
set_max_delay -from [get_regs {audio_link/response_toggle*}] -to [get_regs {audio_link/rsp_sync_0*}] 10.000
set_false_path -hold -from [get_regs {audio_link/response_toggle*}] -to [get_regs {audio_link/rsp_sync_0*}]
set_max_delay -from [get_regs {audio_link/pcm_*}] -to [get_regs {audio_link/shift*}] 15.000
set_false_path -hold -from [get_regs {audio_link/pcm_*}] -to [get_regs {audio_link/shift*}]
set_max_delay -from [get_regs {video_div_pipe*}] -to [get_regs {audio_link/reset_sync_0*}] 15.000
set_false_path -hold -from [get_regs {video_div_pipe*}] -to [get_regs {audio_link/reset_sync_0*}]
set_max_delay -from [get_regs {audio_link/pcm_*}] -to [get_regs {audio_link/data*}] 15.000
set_false_path -hold -from [get_regs {audio_link/pcm_*}] -to [get_regs {audio_link/data*}]
# F05.1 pipelined frame eligibility samples tag only; data remains held
# through the frame boundary. No synchronous clock path is cut.
set_max_delay -from [get_regs {audio_link/pcm_tag*}] -to [get_regs {audio_link/accept_pcm*}] 15.000
set_false_path -hold -from [get_regs {audio_link/pcm_tag*}] -to [get_regs {audio_link/accept_pcm*}]
