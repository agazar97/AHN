"""Translate candidate's exact packed concat/slice equations to uint64_t C++.
Only handles the selected arithmetic expressions, not whole Verilog or vendor
models. Compare against independent F0973 arithmetic for full-width inputs."""
from pathlib import Path
import re, subprocess, tempfile
ROOT=Path(__file__).resolve().parents[1]
src=(ROOT/'rtl/ahn8_apu_f050.v').read_text()
widths={'m':16,'c':16,'gain_base':17,'gain_inc':1,'gain_hi':17,
        'product':33,'mix_source':20,'mix_bias':20,'add_a':24,'add_b':24,
        'add_cin':1,'dsp_gain_out':54,'dsp_phase_out':54}
def mask(w):return f'UINT64_C({(1<<w)-1})'
def expr(s):
    s=s.strip()
    if s.startswith('{'):
        result='UINT64_C(0)'; total=0
        # These actual source expressions contain only flat concatenations.
        for item in s[1:-1].split(','):
            v,w=expr(item)
            result=f'(({result} << {w}) | ({v}))'
            total+=w
        return result,total
    m=re.fullmatch(r"(\d+)'([bdh])([0-9a-f]+)",s)
    if m:
        w=int(m[1]); return f'UINT64_C({int(m[3],{"b":2,"d":10,"h":16}[m[2]])})',w
    m=re.fullmatch(r'(\w+)(?:\[(\d+)(?::(\d+))?\])?',s)
    assert m,s
    n=m[1]; w=widths[n]
    if m[2] is not None:
        hi=int(m[2]);lo=int(m[3] or m[2]);assert hi<w
        w=hi-lo+1;return f'(({n} >> {lo}) & {mask(w)})',w
    return f'({n} & {mask(w)})',w
def decl(n,expected):
    m=re.search(r'wire(?: signed)? \[(\d+):0\] '+n+r'=([^;]+);',src)
    assert m,n
    v,w=expr(m[2]);assert int(m[1])+1==expected==w,(n,w,expected)
    return f'uint64_t {n}={v};\n'
assert re.search(r'wire \[19:0\] mix_bias=mix_source\[19\]\?20\x27d7:20\x27d0;',src)
assert 'wire signed [19:0] mix_div=mix_rounded>>>3;' in src
assert 'assign y=a+b;' in src
assert re.search(r'gain_dsp\(\.a\(dsp_gain_a\),\.b\(dsp_gain_b\),\.y\(dsp_gain_out\)\)',src)
assert re.search(r'phase_dsp\(\.a\(dsp_phase_a\),\.b\(dsp_phase_b\),\.y\(dsp_phase_out\)\)',src)
# Independently verify that carry control equals baseline.
old=(ROOT/'sim/apu_reference_f0973.v').read_text()
compact=lambda x:re.sub(r'\s+','',x)
carry=re.search(r'wire add_cin=(.*?);',src,re.S)[1]
oldcarry=re.search(r"wire \[23:0\] add_result=add_a\+add_b\+\{23'b0,(.*?)\};",old,re.S)[1]
assert compact(carry)==compact(oldcarry)
# Explicit hardware wrapper check, not a vendor primitive simulation.
for pin in [".A(a)",".B(b)",".CASI(55'b0)",".ASIGN(1'b0)",".BSIGN(1'b0)",
            ".ACCLOAD(1'b0)",".CE(1'b1)",".CLK(1'b0)",".RESET(1'b0)",".DOUT(y)"]:
    assert pin in src
for p in ['AREG','BREG','ASIGN_REG','BSIGN_REG','ACCLOAD_REG','OUT_REG','B_ADD_SUB','C_ADD_SUB']:
    assert f"defparam dsp.{p}=1'b0;" in src
generated=decl('dsp_gain_a',54)+decl('dsp_gain_b',54)
generated+='uint64_t dsp_gain_out=(dsp_gain_a+dsp_gain_b)&'+mask(54)+';\n'
for n,w in [('fold',17),('gain',18),('additive_sum',17)]:generated+=decl(n,w)
generated+='uint64_t mix_bias=(mix_source>>19)?7:0;\n'
generated+=decl('dsp_phase_a',54)+decl('dsp_phase_b',54)
generated+='uint64_t dsp_phase_out=(dsp_phase_a+dsp_phase_b)&'+mask(54)+';\n'
for n,w in [('add_result',24),('mix_rounded',20)]:generated+=decl(n,w)
generated+='return {fold,gain,additive_sum,add_result,mix_rounded};\n'
with tempfile.TemporaryDirectory() as tmp:
    Path(tmp,'dsp_expr.h').write_text(generated)
    exe=Path(tmp,'test')
    subprocess.run(['g++','-O3','-std=c++17','-Wall','-Wextra','-I',tmp,
                    str(ROOT/'sim/dsp_subset0975.cpp'),'-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
