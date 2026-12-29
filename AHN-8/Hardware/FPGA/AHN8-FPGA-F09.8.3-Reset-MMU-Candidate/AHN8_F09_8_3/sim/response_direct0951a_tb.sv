module response_direct0951a_tb;
 bit clk=0,mem=0,rst=1,lock=1,fail=0,stall=0;
 always #5 clk=~clk;
 always #3 mem=~mem;
 logic [2:0] valid=0;
 wire [2:0] ready,rv;
 wire init,fault,bv,br,done,err,mv,re;
 wire [127:0] data,bd;
 wire [22:0] ma,ba;
 wire [7:0] bw;
 wire wr,line;
 wire [127:0] word_out={4{9'h155,ma}};
 ahn8_mem_arbiter a(.clk(clk),.rst(rst),.enabled(init),.backend_fault(fault),
 .vdp_urgent(1'b0),.valid(valid),.write(3'b0),.line(3'b010),
 .addr({23'd3,23'd2,23'd1}),.wdata(24'd0),.ready(ready),.rsp_valid(rv),
 .rsp_error(re),.rsp_data(data),.busy(),.b_valid(bv),.b_ready(br),
 .b_write(wr),.b_line(line),.b_addr(ba),.b_wdata(bw),
 .b_rsp_valid(done),.b_rsp_error(err),.b_rsp_data(bd));
 ahn8_mem_cdc #(.REQ_TIMEOUT(40),.INIT_TIMEOUT(60),.RAW_LINE(1),.DIRECT_LINE(1)) c(
 .s_clk(clk),.s_rst(rst),.m_clk(mem),.m_rst(rst),.phy_lock_ok(lock),
 .m_initialized(1'b1),.m_fault(fail),.s_valid(bv),.s_write(wr),.s_line(line),
 .s_addr(ba),.s_wdata(bw),.s_ready(br),.s_initialized(init),.s_rsp_valid(done),
 .s_rsp_error(err),.s_rsp_data(bd),.s_fault(fault),.s_busy(),.m_valid(mv),
 .m_write(),.m_line(),.m_addr(ma),.m_wdata(),.m_ready(!stall),
 .m_rsp_valid(mv&&!stall),.m_rsp_error(1'b0),.m_rsp_data(word_out));
 task automatic restart;
  rst=1;valid=0;lock=1;fail=0;stall=0;
  repeat(4) @(negedge clk);
  rst=0;
  while(!br) @(negedge clk);
 endtask
 task automatic check_rsp(input logic [2:0] owner,input logic error,input logic [22:0] id);
  while(rv==0) @(negedge clk);
  if(rv!==owner || re!==error || data!==(error?128'b0:{4{9'h155,id}}))
    $fatal(1,"owner %b error %b data %h",rv,re,data);
  @(negedge clk);
  if(|rv)$fatal(1,"duplicate");
 endtask
 initial begin
  restart();
  valid=7;
  repeat(100)begin
   check_rsp(1,0,1);check_rsp(2,0,2);check_rsp(4,0,3);
  end
  // CPU already accepted on the edge after the last debug response.
  valid=0;
  while(!done) @(negedge clk);
  lock=0;
  check_rsp(1,0,1);
  if(!fault)$fatal(1,"lock loss");
  restart();valid=1;check_rsp(1,0,1);
  // Drop lock in SEND before mailbox acceptance, with old data present.
  valid=0;lock=0;check_rsp(1,1,0);
  restart();valid=2;stall=1;check_rsp(2,1,0);
  restart();valid=4;stall=1;
  while(!mv) @(negedge clk);
  fail=1;check_rsp(4,1,0);
  if(!fault)$fatal(1,"missing sticky fault");
  $display("PASS 300 contended reads, lock loss at delivery and SEND, timeout, sticky engine fault");
  $finish;
 end
 initial #100000 $fatal(1,"timeout");
endmodule
