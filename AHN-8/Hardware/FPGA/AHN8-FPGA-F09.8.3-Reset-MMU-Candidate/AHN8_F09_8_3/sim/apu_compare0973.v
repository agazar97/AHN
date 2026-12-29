module apu_compare0973(
 input wire clk,rst,sample_tick,
 input wire [7:0] addr,wdata,input wire write_commit,
 output wire [7:0] rdata,
 output wire ready,initialized,sample_valid,
 output wire signed [15:0] left,right,
 output wire mismatch
);
 wire [7:0] old_rdata;
 wire old_ready,old_initialized,old_sample_valid;
 wire signed [15:0] old_left,old_right;
 ahn8_apu_f050 dut(clk,rst,sample_tick,addr,wdata,write_commit,rdata,ready,initialized,sample_valid,left,right);
 apu_reference_f0970 gold(clk,rst,sample_tick,addr,wdata,write_commit,old_rdata,old_ready,old_initialized,old_sample_valid,old_left,old_right);
 // The MMIO read data is specified when ready. Outputs and handshake are
 // compared each clock, including cycle alignment through render/commands.
 assign mismatch={ready,initialized,sample_valid,left,right} !==
                 {old_ready,old_initialized,old_sample_valid,old_left,old_right} ||
                 (ready && old_ready && rdata !== old_rdata);
endmodule
