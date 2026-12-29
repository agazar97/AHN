"""Summarize one Gowin PnR directory or ZIP against F09.0.0."""
from pathlib import Path
import argparse, html, re, zipfile

def require(cond, msg):
    if not cond:
        raise SystemExit('INCOMPLETE OR FAILED: '+msg)

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('report',type=Path,help='impl/pnr folder or a ZIP containing it')
args=parser.parse_args()
z=zipfile.ZipFile(args.report) if args.report.is_file() else None
files=z.namelist() if z else [str(p) for p in args.report.rglob('*') if p.is_file()]
def unique(test):
    got=[f for f in files if test(Path(f).name.lower())]
    require(len(got)==1,'use one build containing a single set of PnR outputs')
    return got[0]
def read(f):
    return (z.read(f) if z else Path(f).read_bytes()).decode('utf-8',errors='replace')
report=unique(lambda n:n.endswith('.rpt.txt'))
name=Path(report).name[:-8]
recent=('AHN8_F09_7_7a','AHN8_F09_8_0','AHN8_F09_8_1','AHN8_F09_8_2','AHN8_F09_8_3')
def output(suffix):
    return unique(lambda n:n==(name+suffix).lower())
print('Build',name)
require(name in ('AHN8_F08_0_0','AHN8_F08_1_0','AHN8_F09_0_0','AHN8_F09_0_1','AHN8_F09_0_2','AHN8_F09_1_0','AHN8_F09_2_0','AHN8_F09_3_0','AHN8_F09_4_0','AHN8_F09_4_0a','AHN8_F09_4_0b','AHN8_F09_4_1','AHN8_F09_5_0','AHN8_F09_5_0a','AHN8_F09_5_1a','AHN8_F09_5_1b','AHN8_F09_5_1c','AHN8_F09_6_0','AHN8_F09_6_1','AHN8_F09_6_2','AHN8_F09_6_2a','AHN8_F09_6_3','AHN8_F09_6_5','AHN8_F09_7_0')+recent,'expected supported AHN-8 build name')
cfg=read(unique(lambda n:n=='device.cfg'))
require(re.search(r'(?im)^\s*set SSPI regular_io\s*=\s*true\s*$',cfg),'enable Use SSPI as regular IO and rerun')
r=read(report)
require('GW1NR-LV9QN88PC6/I5' in r and 'ERROR' not in r,'part or PnR error')
pins=[('pico_tx',56,1,'out'),('pico_rx',57,1,'in')]
if name.startswith('AHN8_F09_'):
    pins += [('debug_tx',17,2,'out'),('debug_rx',18,2,'in')]
if name=='AHN8_F09_7_0' or name in recent:
    pins += [('spi_sck',35,2,'out'),('spi_mosi',40,2,'out'),('spi_miso',41,2,'in'),('spi_cs_n',42,2,'out')]
if name in ('AHN8_F09_8_0','AHN8_F09_8_1','AHN8_F09_8_2','AHN8_F09_8_3'):
    pins += [('uart_tx',54,1,'out'),('uart_rx',55,1,'in')]
for sig,pin,bank,direction in pins:
    m=re.search(rf'(?m)^\s*{sig}\s*\|[^|]*\|\s*{pin}/{bank}\s*\|[^|]*\|\s*{direction}\s*\|[^|]*\|[^|]*\|\s*LVCMOS33\s*\|',r)
    require(m,sig+' binding/direction/IO type')
if name in ('AHN8_F09_6_3','AHN8_F09_6_5','AHN8_F09_7_0')+recent:
    exp=[(f'gpio[{i}]',pin,2) for i,pin in enumerate((25,26,27,28,29,30,33,34))]
    exp += [('i2c_sda',51,1),('i2c_scl',53,1)]
    for sig,pin,bank in exp:
        m=re.search(rf'(?m)^\s*{re.escape(sig)}\s*\|[^|]*\|\s*{pin}/{bank}\s*\|[^|]*\|\s*(?:inout|bidir|io)\s*\|[^|]*\|[^|]*\|\s*LVCMOS33\s*\|',r,re.I)
        require(m,sig+' bidirectional 3.3V pin binding (check report direction spelling if necessary)')
    print('PASS ten expansion I/O pin bindings')
logfile=Path(report).with_name(name+'.log')
matches=[f for f in files if Path(f)==logfile]
require(len(matches)==1,'missing or ambiguous PnR log')
log=read(matches[0])
require('Placement and routing completed' in log and 'Bitstream generation completed' in log,'routing or bitstream incomplete')
fs=output('.fs')
require((z.getinfo(fs).file_size if z else Path(fs).stat().st_size)>0,'empty .fs')
for key,old,total in [('Logic',8305,8640),('CLS',4281,4320),('Register',3591,6771),('BSRAM',25,26)]:
    m=re.search(rf'(?m)^\s*{key}\s*\|\s*(\d+)/(\d+)',r)
    require(m and int(m[2])==total,key+' resource table')
    n=int(m[1])
    prev={'Logic':8308,'CLS':4288,'Register':3603,'BSRAM':25}[key]
    latest={'Logic':8403,'CLS':4303,'Register':3604,'BSRAM':25}[key]
    routed={'Logic':8356,'CLS':4297,'Register':3477,'BSRAM':25}[key]
    rollback={'Logic':8234,'CLS':4271,'Register':3478,'BSRAM':25}[key]
    baseline={'Logic':8251,'CLS':4272,'Register':3418,'BSRAM':25}[key]
    if name in recent:
        base={'Logic':8096,'CLS':4226,'Register':3491,'BSRAM':25}[key]
        print(f'{key:10s} {n:4d}/{total:4d}   {total-n:4d} free   {n-base:+4d} used vs F09.7.7a')
        continue
    print(f'{key:10s} {n:4d}/{total:4d}   {total-n:4d} free   {baseline-n:+4d} saved vs F09.6.5   {routed-n:+4d} saved vs F09.5.1c   {rollback-n:+4d} saved vs F09.5.1b')
t=read(output('_tr_content.html'))
rows=[' '.join(html.unescape(re.sub('<[^>]+>',' ',l)).split()) for l in re.split('</(?:tr|h[0-9]|p|div)>',t,flags=re.I)]
violations=[]
for k in ('Setup','Hold'):
    count_rows=[r for r in rows if r.startswith('Numbers of '+k+' Violated Endpoints ')]
    require(len(count_rows)==1,k+' missing/ambiguous violation summary')
    count=int(count_rows[0].split()[-1])
    print(f'{k:10s} {count} violated endpoints (including ' + ('recovery)' if k=='Setup' else 'removal)'))
    if count: violations.append(k+' endpoints')
for k in ('Setup','Hold','Recovery','Removal'):
    label=k+' Paths Table'
    require(label in rows,'missing '+label)
    i=rows.index(label)+3
    slacks=[]
    while i<len(rows) and re.match(r'^\d+ [-+]?\d+\.\d+ ',rows[i]):
        slacks.append(float(rows[i].split()[1]))
        i+=1
    require(slacks,k+' paths missing')
    print(f'{k:10s} worst reported slack {min(slacks):+.3f} ns')
    if min(slacks)<0: violations.append(k+' slack')
require(not violations, ', '.join(violations))
if name=='AHN8_F09_7_0' or name in recent:
    commands=[line for line in rows if line.startswith('TC_')]
    require(len(commands)==40 and all(' Actived ' in line for line in commands),'expected all 40 SDC commands active')
    print('PASS 40 active SDC commands')
if name in ('AHN8_F09_4_0b','AHN8_F09_4_1','AHN8_F09_5_0','AHN8_F09_5_0a','AHN8_F09_5_1a','AHN8_F09_5_1b','AHN8_F09_5_1c','AHN8_F09_6_0','AHN8_F09_6_1','AHN8_F09_6_2','AHN8_F09_6_2a','AHN8_F09_6_3','AHN8_F09_6_5','AHN8_F09_7_0')+recent:
    require(re.search(r'(?m)^\s*psram_instance/ddr_rsti\s*\|\s*PRIMARY\s*\|',r),
            'ddr_rsti did not bind to a PRIMARY resource')
    for net in ('clk_27m_d','video_pixel_clk','psram_init_clk','mem_clk','video_serial_clk'):
        require(re.search(r'(?m)^\s*'+re.escape(net)+r'\s*\|\s*PRIMARY\s*\|',r),
                'existing true clock not on PRIMARY: '+net)
    print('PASS DDR reset and five existing clock nets on PRIMARY')
print('PASS selected report checks. Inspect clock coverage and exceptions in Gowin.')
