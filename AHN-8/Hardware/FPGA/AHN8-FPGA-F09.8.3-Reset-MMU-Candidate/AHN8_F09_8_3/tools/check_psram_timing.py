"""Summarize Gowin 1.9.11 timing HTML or a PNR ZIP. This is a triage tool."""
import argparse
import collections
import html
import re
from pathlib import Path
import zipfile


def read_report(path):
    if not zipfile.is_zipfile(path):
        return path.read_text(encoding='utf-8', errors='replace')
    with zipfile.ZipFile(path) as z:
        matches = [f for f in z.namelist() if f.lower().endswith('_tr_content.html')]
        if len(matches) != 1:
            raise ValueError('Provide exactly one *_tr_content.html or a ZIP containing one')
        print('Report', matches[0])
        return z.read(matches[0]).decode('utf-8','replace')


def rows(s):
    for tr in re.findall(r'<tr\b[^>]*>(.*?)</tr>', s, re.I | re.S):
        yield ' '.join(html.unescape(re.sub('<[^>]+>', ' ', tr)).split())


def analyze(s, legacy=False):
    lines = list(rows(s))
    issues = []
    counts = {}
    for kind in ('Setup','Hold'):
        vals = [int(x.split()[-1]) for x in lines if x.startswith('Numbers of '+kind+' Violated Endpoints ')]
        if len(vals) != 1:
            raise ValueError('Missing or ambiguous '+kind+' endpoint count')
        counts[kind] = vals[0]
    print('Violated endpoints', counts)
    clocks = [('psram_phy',81,'clk_27m','clk_27m','pll/rpll_inst/CLKOUT'),
              ('psram_init',27,'pll/rpll_inst/CLKOUT','psram_phy','pll/rpll_inst/CLKOUTD3'),
              ('video_serial',126,'clk_27m','clk_27m','video_pll/rpll_inst/CLKOUT'),
              ('video_pixel',25.2,'video_pll/rpll_inst/CLKOUT','video_serial','video_div/CLKOUT'),
              ('psram_user',40.5,'pll/rpll_inst/CLKOUT','psram_phy','psram_instance/clkdiv/CLKOUT')]
    for name,freq,source,master,pin in clocks:
        found = [r.split() for r in lines if re.match(r'^\d+ '+name+r' (?:Generated|Base) ',r)]
        for row in found:
            print('Clock',*row[1:])
        if len(found)!=1 or len(found[0])!=10 or found[0][2]!='Generated' or abs(float(found[0][4])-freq)>.005 or found[0][-3:]!=[source,master,pin]:
            issues.append('Check generated clock definition for '+name)

        elif name=='psram_init' and (abs(float(found[0][5])-6.173)>.005 or abs(float(found[0][6])-24.691)>.005):
            issues.append('Check D3 waveform against PHY edges 2, 5 and 8')

    # Location is present only if a detailed path includes the mapped FF.
    locs = {m.group(1) for row in lines
            if (m := re.search(r' (R\d+C\d+)\[\d+\]\[[AB]\] tmds_reset_s0/(?:CLK|Q|PRESET|D)$',row))}
    print('TMDS reset tile', ', '.join(sorted(locs)) or 'not shown, verify R2C40 in FloorPlanner')
    if locs and locs != {'R2C40'}:
        issues.append('Shared TMDS reset outside R2C40')
    lanes = {lane+'/ser/RESET' for lane in ('vc','vr','vg','vb')}
    negative = {'Setup':set(),'Hold':set()}
    for kind in ('Setup','Hold','Recovery','Removal'):
        section = re.search(r'name="'+kind+r'_Slack_Table".*?<table\b[^>]*>(.*?)</table>',s,re.S|re.I)
        paths = []
        if section:
            for r in rows(section.group(1)):
                fields = r.split()
                if fields and fields[0].isdigit():
                    if len(fields)!=9:
                        raise ValueError('Unexpected path row '+r)
                    paths.append(fields)
        if not paths:
            issues.append('No readable '+kind+' rows')
            continue
        worst = min(paths,key=lambda row:float(row[1]))
        print(kind,len(paths),'listed, worst', worst[1],'ns',worst[2],'->',worst[3])
        group = 'Setup' if kind in ('Setup','Recovery') else 'Hold'
        negative[group].update(p[3] for p in paths if float(p[1]) < 0)
        if float(worst[1]) < 0:
            issues.append('Negative '+kind+' slack')
        if kind in ('Recovery','Removal'):
            lane_paths = [p for p in paths if p[3] in lanes]
            shown = {p[3] for p in lane_paths}
            print('  HDMI serializer RESET pins listed',len(shown),'of 4')
            if shown != lanes:
                print('  Not listed in this table',*sorted(lanes-shown))
            for p in sorted(lane_paths,key=lambda p:(p[3],float(p[1]))):
                print(' ',p[3],'slack (ns)',p[1],p[4],'->',p[5],'data (ns)',p[8])
                if p[2]!='tmds_reset_s0/Q' or p[4]!=('video_pixel:[F]' if legacy else 'video_serial:[R]'):
                    issues.append('Unexpected shared reset launch at '+p[3])
            reset_paths = [p for p in paths if p[2].startswith('psram_instance/u_psram_sync/')
                           and p[3].endswith('/RESET') and p[5].startswith('psram_phy:')]
            sources = collections.Counter(p[2] for p in reset_paths)
            print('  PHY RESET destinations listed', len({p[3] for p in reset_paths}), 'paths by source', dict(sources))
            if any(row[4]!='psram_init:[R]' for row in reset_paths):
                issues.append('Unexpected PHY reset launch clock for '+kind)
            preset = [p for p in paths if ('tmds_reset' in p[3] or 'tmds_release_stage' in p[3]) and p[3].endswith('/PRESET')]
            if preset:
                print('  HDMI preset worst (ns)',*min(preset,key=lambda p:float(p[1]))[1:6])
                if any(row[4]!='video_pixel:[R]' or row[5]!=('video_pixel:[F]' if legacy else 'video_serial:[R]') for row in preset):
                    issues.append('Unexpected TMDS preset clock relationship for '+kind)
            if reset_paths:
                p = min(reset_paths,key=lambda p:float(p[1]))
                print('  Worst PHY RESET (ns) slack',p[1],*p[4:6],'relationship',p[6],'table skew',p[7],'data',p[8])
    for kind,count in counts.items():
        seen = len(negative[kind])
        print(kind,'category, distinct negative destination pins listed',seen,'of',count,'reported endpoints')
        if count:
            issues.append(kind+' category violations')
        if seen < count:
            issues.append('Incomplete '+kind+' failure list. Export more paths.')
    for cell in ('cs_memsync_3_s0','dll_rst_s0','ddr_rsti_s0'):
        locs = sorted({r.split()[-2] for r in lines if re.search(r' psram_instance/u_psram_sync/'+cell+r'/(Q|I[01]|F)$',r)
                       and re.fullmatch(r'R\d+C\d+\[\d+\]\[[AB]\]',r.split()[-2])})
        print(cell,', '.join(locs) if locs else 'location absent from listed paths')
        if any(not x.startswith('R18C3[') for x in locs):
            issues.append(cell+' outside target tile')
    for msg in issues:
        print('REVIEW',msg)
    print('Check path coverage, both reset sources, all DDR and HDMI resets and constraint warnings in Gowin.')
    return int(bool(issues))


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('report',type=Path)
    ap.add_argument('--legacy-pixel-reset', action='store_true', help='for F09.0.0 and older pixel-clock reset launch')
    try:
        args=ap.parse_args()
        raise SystemExit(analyze(read_report(args.report), args.legacy_pixel_reset))
    except (OSError,ValueError,zipfile.BadZipFile) as exc:
        ap.error(str(exc))
