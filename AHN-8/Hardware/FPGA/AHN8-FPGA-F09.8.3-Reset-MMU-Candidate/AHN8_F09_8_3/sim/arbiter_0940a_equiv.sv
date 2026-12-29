// Cycle-for-cycle comparison with the F09.4.0 arbiter, including faults
// and urgent-video reservations. The reference is generated from the
// preserved original source (module name only changed).
module arbiter_0940a_equiv;
 reg clk=0,rst=1,enabled=0,backend_fault=0,vdp_urgent=0;
 reg [2:0] valid=0,write=0,line=0;
 reg [68:0] addr=0;
 reg [23:0] wdata=0;
 reg b_ready=0,b_rsp_valid=0,b_rsp_error=0;
 reg [127:0] b_rsp_data=0;
 wire [2:0] ready[2],rsp_valid[2];
 wire rsp_error[2],busy[2],b_valid[2],b_write[2],b_line[2];
 wire [127:0] rsp_data[2];
 wire [22:0] b_addr[2];
 wire [7:0] b_wdata[2];
 `define PORTS(k) .clk(clk),.rst(rst),.enabled(enabled),.backend_fault(backend_fault),.vdp_urgent(vdp_urgent),.valid(valid),.write(write),.line(line),.addr(addr),.wdata(wdata),.ready(ready[k]),.rsp_valid(rsp_valid[k]),.rsp_error(rsp_error[k]),.rsp_data(rsp_data[k]),.busy(busy[k]),.b_valid(b_valid[k]),.b_write(b_write[k]),.b_line(b_line[k]),.b_addr(b_addr[k]),.b_wdata(b_wdata[k]),.b_ready(b_ready),.b_rsp_valid(b_rsp_valid),.b_rsp_error(b_rsp_error),.b_rsp_data(b_rsp_data)
 ahn8_mem_arbiter dut(`PORTS(0));
 ahn8_mem_arbiter_reference ref_dut(`PORTS(1));
 integer cycles=0;
 task compare;
   if ({ready[0],rsp_valid[0],rsp_error[0],rsp_data[0],busy[0],b_valid[0],b_write[0],b_line[0],b_addr[0],b_wdata[0]} !==
       {ready[1],rsp_valid[1],rsp_error[1],rsp_data[1],busy[1],b_valid[1],b_write[1],b_line[1],b_addr[1],b_wdata[1]})
     $fatal(1,"arbiter mismatch at cycle %0d",cycles);
 endtask
 task tick;
   #1; compare(); clk=1; #1; compare(); clk=0; cycles++;
 endtask
 initial begin
   #1; clk=1; #1; clk=0; rst=0;
   // Establish each next-turn priority, then enumerate all request masks,
   // urgent, enabled, and backend-fault states.
   for(int t=0;t<3;t++) for(int mask=0;mask<8;mask++)
     for(int mode=0;mode<8;mode++) begin
       rst=1;tick();rst=0;enabled=1;backend_fault=0;vdp_urgent=0;
       valid=3'b001<<((t+2)%3);b_ready=1;b_rsp_valid=1;tick();tick();
       valid=3'(mask);{enabled,backend_fault,vdp_urgent}=3'(mode);tick();
       backend_fault=0;valid=0;b_ready=1;b_rsp_valid=1;tick();tick();
     end
   // Stress every output even when not owned, mixed admission/response
   // delays, mid-flight faults, request changes, and resets.
   for(int i=0;i<100000;i++)begin
     rst=($urandom_range(0,511)==0);enabled=($urandom_range(0,7)!=0);
     backend_fault=($urandom_range(0,31)==0);vdp_urgent=($urandom_range(0,3)==0);
     valid=3'($urandom);write=3'($urandom);line=3'($urandom);
     addr=69'({$urandom,$urandom,$urandom});wdata=24'($urandom);
     b_ready=1'($urandom);b_rsp_valid=1'($urandom);b_rsp_error=1'($urandom);
     b_rsp_data={$urandom,$urandom,$urandom,$urandom};tick();
   end
   $display("PASS cycle-for-cycle F09.4.0 arbiter equivalence: %0d cycles, exhaustive grant masks/priority/urgent/enabled/fault and randomized transactions",cycles);
   $finish;
 end
endmodule
