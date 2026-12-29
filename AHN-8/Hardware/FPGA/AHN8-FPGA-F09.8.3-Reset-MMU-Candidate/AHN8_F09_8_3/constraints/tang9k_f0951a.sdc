# F06.2.0c. Keep inter-clock setup/hold and recovery/removal checks active.
create_clock -name clk_27m -period 37.037 -waveform {0 18.5185} [get_ports {clk_27m}]
create_generated_clock -name psram_phy -source [get_ports {clk_27m}] -multiply_by 3 [get_pins {pll/rpll_inst/CLKOUT}]
# Gowin UG286, rPLL CLKOUTD3 sourced by CLKOUT. Its first rise is
# CLKOUT fall 1, its fall is the second subsequent rise, period 3 cycles.
create_generated_clock -name psram_init -source [get_pins {pll/rpll_inst/CLKOUT}] -edges {2 5 8} [get_pins {pll/rpll_inst/CLKOUTD3}]
create_generated_clock -name psram_user -source [get_pins {pll/rpll_inst/CLKOUT}] -divide_by 2 [get_pins {psram_instance/clkdiv/CLKOUT}]

# AHN-8 bundled-data handshakes: bounds retained from F.0.3.2.
set_max_delay -from [get_regs {core/mailbox/request_payload*}] -to [get_regs {core/mailbox/command*}] 15.000
set_false_path -hold -from [get_regs {core/mailbox/request_payload*}] -to [get_regs {core/mailbox/command*}]
# F09.5.1a: engine cache is the registered data launch node; mailbox
# keeps the error/zero flags and the existing destination capture.
set_max_delay -from [get_regs {core/engine/line_data*}] -to [get_regs {core/mailbox/s_rsp_data*}] 15.000
set_false_path -hold -from [get_regs {core/engine/line_data*}] -to [get_regs {core/mailbox/s_rsp_data*}]
set_max_delay -from [get_regs {core/mailbox/response_zero*}] -to [get_regs {core/mailbox/s_rsp_data*}] 15.000
set_false_path -hold -from [get_regs {core/mailbox/response_zero*}] -to [get_regs {core/mailbox/s_rsp_data*}]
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
set_max_delay -from [get_regs {audio_serial_rst*}] -to [get_regs {audio_link/reset_sync_0*}] 15.000
set_false_path -hold -from [get_regs {audio_serial_rst*}] -to [get_regs {audio_link/reset_sync_0*}]
# F06.1.5: shift captures the complete payload, including the MSB.
# Only synchronous serial-domain registers drive data. Time both paths.
set_max_delay -from [get_regs {audio_link/pcm_tag*}] -to [get_regs {audio_link/accept_pcm*}] 15.000
set_false_path -hold -from [get_regs {audio_link/pcm_tag*}] -to [get_regs {audio_link/accept_pcm*}]

# Sticky PSRAM fault crosses to stage 0 only. Retain the routing bound
# and normal setup/hold between synchronizer stages. Verify mapped names.
set_max_delay -from [get_regs {core/engine/fault_s0}] -to [get_regs {core/mailbox/fault_sync_0_s0}] 10.000
set_false_path -hold -from [get_regs {core/engine/fault_s0}] -to [get_regs {core/mailbox/fault_sync_0_s0}]
