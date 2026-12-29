// Exact bounded arithmetic and commit equations; no timing assumptions.
module commit_fifo0962(
 input [5:0] head,tail,length,
 input pop,available,intent,apu_ready,write_latched,
 input [3:0] region,
 output match
);
 wire [5:0] count=tail-head;
 wire [5:0] room=6'd32-count+{5'd0,pop};
 wire old_overflow=length>room;
 wire [5:0] old_tail=old_overflow ? tail+room : tail+length;
 wire [5:0] neg_count=head-tail;
 wire [5:0] room_base={~neg_count[5],neg_count[4:0]};
 wire [6:0] deficit={1'b0,length}-{1'b0,room_base};
 wire overflow_now=!deficit[6] && ((|deficit[5:1]) || (deficit[0]&&!pop));
 wire [5:0] head_next=head+1'b1;
 wire [5:0] full_tail=pop ? {~head_next[5],head_next[4:0]} : {~head[5],head[4:0]};
 wire [5:0] new_tail=overflow_now ? full_tail : tail+length;
 wire valid=count<=32 && length>0 && length<=32;
 wire fifo_match=!valid || ({old_overflow,old_tail}=={overflow_now,new_tail});
 // Region predicates are mutually exclusive. CPU commit is intent & ready.
 wire ready=available&&(region!=8||apu_ready);
 wire old_commit=intent&&ready;
 wire local_commit=available&&intent;
 wire [5:0] old_select={old_commit&&region==2&&write_latched,
   old_commit&&region==7,old_commit&&region==8&&write_latched,
   old_commit&&region==9&&write_latched,old_commit&&region==10&&write_latched,
   old_commit&&region==11};
 wire [5:0] new_select={local_commit&&region==2&&write_latched,
   local_commit&&region==7,local_commit&&region==8&&apu_ready&&write_latched,
   local_commit&&region==9&&write_latched,local_commit&&region==10&&write_latched,
   local_commit&&region==11};
 assign match=fifo_match&&(old_select==new_select);
endmodule
