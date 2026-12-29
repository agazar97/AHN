"""Check that each revised CDC max-delay constraint has reported setup paths.
Does not certify all 128 bits or validate hold by itself; inspect Gowin
constraint coverage and no unmatched-register warnings, plus check_route.
"""
import argparse,re,html
from pathlib import Path
from check_psram_timing import read_report
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('report',type=Path)
a=p.parse_args()
s=read_report(a.report)
sources=['core/engine/line_data','core/mailbox/response_zero','core/mailbox/response_payload']
for source in sources:
    target='core/mailbox/s_rsp' if source.endswith('response_payload') else 'core/mailbox/s_rsp_data'
    pattern=r'<h4>Timing Path Constraint\[\d+\]: set_max_delay -from \[get_regs \{'+re.escape(source)+r'\*\}\] -to \[get_regs \{'+re.escape(target)+r'\*\}\] 15\.000</h4>(.*?)(?=<h4>Timing Path Constraint|\Z)'
    matches=re.findall(pattern,s,re.S)
    good=[]
    for block in matches:
        for summary in re.findall(r'<table class="summary_table">(.*?)</table>',block,re.S):
            entries={}
            for row in re.findall(r'<tr>(.*?)</tr>',summary,re.S):
                t=[html.unescape(re.sub('<[^>]+>','',x)).strip() for x in re.findall(r'<td[^>]*>(.*?)</td>',row,re.S)]
                if len(t)==2: entries[t[0]]=t[1]
            if entries.get('From','').startswith(source) and entries.get('To','').startswith(target):
                if entries.get('Launch Clk')!='psram_user:[R]' or entries.get('Latch Clk')!='clk_27m:[R]':
                    raise SystemExit('FAIL unexpected clocks: '+str(entries))
                good.append(float(entries['Slack']))
    if not good or min(good)<0:
        raise SystemExit('FAIL missing constrained setup paths or negative slack: '+source)
    print(f'PASS {source}: {len(good)} paths shown, min slack {min(good):+.3f} ns')
print('Inspect all matching endpoints, constraint warnings and overall timing in Gowin.')
