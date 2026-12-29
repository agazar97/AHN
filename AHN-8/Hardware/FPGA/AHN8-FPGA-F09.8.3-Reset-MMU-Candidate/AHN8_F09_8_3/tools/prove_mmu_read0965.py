"""SAT proof of the actual old/new register read mux and resident RAM address."""
from pathlib import Path
import tempfile,re
from pyosys import libyosys as ys
root=Path(__file__).resolve().parents[1]
old=(root/'sim/f0963/ahn8_mmu.v').read_text()
new=(root/'rtl/ahn8_mmu.v').read_text()
def declaration(src,name):
    return re.search(r'wire\s+\[\d+:\d+\]\s+'+name+r'\s*=.*?;',src,re.S)[0]
region=re.search(r'localparam \[3:0\] ROM=.*?;',old)[0]
assert region in new
oldcase=re.search(r'case\(region\).*?default:rsp_rdata<=8\'hFF;\s*endcase',old,re.S)[0].replace('rsp_rdata<=','old_data=')
newexpr=re.search(r'rsp_rdata<=~\(.*?;',new,re.S)[0].replace('rsp_rdata<=','assign new_data=')
code="""module mux_miter(input [3:0] region,input [15:0] addr,BANKS,
 input [7:0] bank,rom_byte,program_byte,vdp_rdata,apu_rdata,timer_pic_rdata,
 input_data,sd_rdata,ext_io_rdata,input overlay,output mismatch);
 reg [7:0] old_data; wire [7:0] new_data;
"""+region+"\n"+declaration(new,'mmu_read_data')+"\nalways @* begin\n"+oldcase+"\nend\n"+newexpr+"\nassign mismatch=old_data!=new_data;\nendmodule\n"
def addr_expr(src):
    return declaration(src,'program_addr')
for pages in range(1,8):
    code+=f"""module address_miter{pages}(input [15:0] addr,output mismatch);
 localparam PROGRAM_PAGES={pages};
 localparam [15:0] PROGRAM_END=16'h1000+(PROGRAM_PAGES*4096);
 {addr_expr(old).replace('program_addr','old_addr')}
 {addr_expr(new).replace('program_addr','new_addr')}
 assign mismatch=(addr>=16'h1000&&addr<PROGRAM_END)&&(old_addr!=new_addr);
 endmodule
 """
with tempfile.TemporaryDirectory() as t:
    p=Path(t)/'miter.v';p.write_text(code)
    for top in ['mux_miter']+['address_miter'+str(p) for p in range(1,8)]:
        d=ys.Design();ys.run_pass(f'read_verilog -noautowire "{p}"',d)
        ys.run_pass(f'prep -top {top}; sat -verify -prove mismatch 0 -show-inputs',d)
        print('PASS',top,flush=True)
