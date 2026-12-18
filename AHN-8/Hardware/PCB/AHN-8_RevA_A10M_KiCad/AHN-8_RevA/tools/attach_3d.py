#!/usr/bin/python3
import pcbnew as p, pathlib, csv, json
root=pathlib.Path(__file__).resolve().parent.parent; path=root/'AHN-8_RevA.kicad_pcb'
b=p.LoadBoard(str(path))
mapping={r['Footprint/reference']:r['Local STEP'] for r in csv.DictReader(open(root/'A10M_3D_Model_Manifest.csv'))}
def add(f,filename):
 m=p.FP_3DMODEL();m.m_Filename='${KIPRJMOD}/models_3d/'+filename
 assert (root/'models_3d'/filename).is_file()
 f.Add3DModel(m)
for f in b.GetFootprints():
 key=f.GetFPIDAsString()
 if key in mapping:
  f.Models().clear()
  add(f,mapping[key])
 if f.GetReference() in ('J3','J5'):add(f,mapping[f.GetReference()])
 if f.GetReference()=='BT1':
  f.Reference().SetPosition(p.VECTOR2I(p.FromMM(35+18),p.FromMM(35+68.5)))
  f.Reference().SetTextAngle(p.EDA_ANGLE(0,p.DEGREES_T))
# Project-local footprint model paths too; stock footprints remain installed separately.
for path2 in (root/'AHN8_RevA.pretty').glob('*.kicad_mod'):
 import re
 key='AHN8_RevA:'+path2.stem
 if key not in mapping:continue
 s=path2.read_text()
 if '(model "' in s:
  s=re.sub(r'\(model "[^"]+"',f'(model "${{KIPRJMOD}}/models_3d/{mapping[key]}"',s,count=1)
 else:
  i=s.rfind(')');s=s[:i]+f'  (model "${{KIPRJMOD}}/models_3d/{mapping[key]}" (offset (xyz 0 0 0)) (scale (xyz 1 1 1)) (rotate (xyz 0 0 0)))\n'+s[i:]
 path2.write_text(s)
p.SaveBoard(str(path),b)
