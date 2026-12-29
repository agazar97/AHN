"""Check relevant net assignment and clocks in a single Gowin F09.4.0b PnR set.

This is a binding check, not timing sign-off. Also run check_route.py and
check_psram_timing.py. --baseline prints measured old routing without making
a failed baseline look like a validated F09.4.0b.
"""
import argparse
from pathlib import Path
import re
import zipfile

ap=argparse.ArgumentParser(description=__doc__)
ap.add_argument('report',type=Path)
ap.add_argument('--baseline',action='store_true')
args=ap.parse_args()
if zipfile.is_zipfile(args.report):
    with zipfile.ZipFile(args.report) as z:
        names=[n for n in z.namelist() if n.endswith('.rpt.txt')]
        if len(names)!=1: ap.error('expected one PnR .rpt.txt')
        name=Path(names[0]).name
        s=z.read(names[0]).decode('utf-8','replace')
elif args.report.is_dir():
    paths=list(args.report.rglob('*.rpt.txt'))
    if len(paths)!=1: ap.error('expected one PnR .rpt.txt')
    name=paths[0].name;s=paths[0].read_text(errors='replace')
else:
    name=args.report.name;s=args.report.read_text(errors='replace')
if not args.baseline and name not in ('AHN8_F09_4_0b.rpt.txt','AHN8_F09_4_1.rpt.txt','AHN8_F09_5_0.rpt.txt','AHN8_F09_5_0a.rpt.txt','AHN8_F09_5_1a.rpt.txt','AHN8_F09_5_1b.rpt.txt','AHN8_F09_5_1c.rpt.txt','AHN8_F09_6_0.rpt.txt','AHN8_F09_6_1.rpt.txt','AHN8_F09_6_2.rpt.txt','AHN8_F09_6_2a.rpt.txt','AHN8_F09_6_3.rpt.txt','AHN8_F09_6_5.rpt.txt','AHN8_F09_7_0.rpt.txt'):
    ap.error('expected F09.4.0b through F09.7.0, use --baseline only for older reports')
for kind in ('PRIMARY','LW'):
    m=re.search(r'(?m)^\s*'+kind+r'\s*\|\s*(\d+)/(\d+)',s)
    if not m: ap.error('missing clock utilization: '+kind)
    print(kind,*m.groups(),sep=' ')
nets=('psram_instance/ddr_rsti','clk_27m_d','video_pixel_clk','psram_init_clk','mem_clk','video_serial_clk')
passed=True
for net in nets:
    found=re.findall(r'(?m)^\s*'+re.escape(net)+r'\s*\|\s*(\w+)\s*\|([^\r\n]*)',s)
    if not found: ap.error('missing global route: '+net)
    for route,location in found: print(net,route,location.strip())
    if sum(route=='PRIMARY' for route,_ in found)!=1: passed=False
for net in ('memory_clk','video_serial_clk'):
    if not re.search(r'(?m)^\s*'+re.escape(net)+r'\s*\|\s*HCLK\s*\|',s):
        print('FAIL HCLK binding:',net);passed=False
if args.baseline:
    print('BASELINE ONLY: not a candidate result')
else:
    print('PASS binding only' if passed else 'FAIL primary route binding')
raise SystemExit(0 if args.baseline or passed else 1)
