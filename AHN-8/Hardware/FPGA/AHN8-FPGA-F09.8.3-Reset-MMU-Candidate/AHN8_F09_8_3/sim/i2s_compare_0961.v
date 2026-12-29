module i2s_compare_0961(
 input wire sys_clk,sys_rst,serial_clk,serial_rst,sample_valid,
 input wire [15:0] left,right,
 output wire [4:0] actual,expected,
 output wire timer_diff
);
 ahn8_i2s_link dut(sys_clk,sys_rst,serial_clk,serial_rst,sample_valid,left,right,
   actual[4],actual[3],actual[2],actual[1],actual[0]);
 i2s_reference_f0960 ref_link(sys_clk,sys_rst,serial_clk,serial_rst,sample_valid,left,right,
   expected[4],expected[3],expected[2],expected[1],expected[0]);
 // Compare both edge scheduling and the bit/slot position; no
 // difference in timer phase is permitted after the first reset.
 assign timer_diff=({dut.half_lfsr,dut.half_due,dut.prepare_shift,
                    dut.bit_low,dut.bit_high,dut.right_slot,dut.at_frame_last}
                !== {ref_link.half_lfsr,ref_link.half_due,ref_link.prepare_shift,
                    ref_link.bit_low,ref_link.bit_high,ref_link.right_slot,ref_link.at_frame_last})
                || (dut.prepare_due !== (ref_link.half_lfsr==6'd32))
                || (dut.fall_due !== (ref_link.half_due&&ref_link.bclk))
                || (ref_link.half_due &&
                    (dut.reload_long !== (!ref_link.bclk&&ref_link.at_frame_last)));
endmodule
