#!/usr/bin/python3
import pcbnew as p,math,json,pathlib
root=pathlib.Path(__file__).resolve().parent.parent
b=p.LoadBoard(str(root/'AHN-8_RevA.kicad_pcb'))
d={}
for f in b.GetFootprints():
 key=f.GetFPIDAsString()
 if key in d:continue
 model=list(f.Models());name=key.split(':')[-1]
 orig=str(model[0].m_Filename) if model else ''
 a=f.GetOrientation().AsRadians();pads=[]
 for pad in f.Pads():
  if not pad.GetNumber():continue
  q=pad.GetPosition()-f.GetPosition();x=p.ToMM(q.x);y=p.ToMM(q.y)
  # transform global coordinates into footprint-local PCB coordinates, then flip Y for CAD
  u=x*math.cos(a)-y*math.sin(a);v=x*math.sin(a)+y*math.cos(a)
  pads.append([round(u,5),round(-v,5),p.ToMM(pad.GetSize().x),p.ToMM(pad.GetSize().y)])
 d[key]=dict(name=name,key=key,pads=pads,original=orig)
(root/'A10M_Model_Input.json').write_text(json.dumps(list(d.values()),indent=2))
