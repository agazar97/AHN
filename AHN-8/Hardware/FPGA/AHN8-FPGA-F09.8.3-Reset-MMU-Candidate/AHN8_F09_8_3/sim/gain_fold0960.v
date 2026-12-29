// Exhaustive proof for every 33-bit product, independent of sample bounds.
module gain_fold0960(input [32:0] product, output match);
 wire signed [16:0] h=product[32:16];
 wire signed [17:0] old_fold=$signed({h[16],h})+$signed({2'b0,product[15:0]});
 wire old_inc=product[32] ? (old_fold>18'sd0) : (old_fold>=18'sd65535);
 wire [16:0] fold={1'b0,h[15:0]}+{1'b0,product[15:0]};
 wire new_inc=product[32] ? (fold[16] && (|fold[15:0])) : (fold[16] || (&fold[15:0]));
 assign match=(old_inc==new_inc);
endmodule
