#!/usr/bin/python3
import pcbnew as p, pathlib, json, csv, collections, math
root=pathlib.Path(__file__).resolve().parent.parent
b=p.LoadBoard(str(root/'AHN-8_RevA.kicad_pcb'))
def vec(x,y):return p.VECTOR2I(p.FromMM(x+35),p.FromMM(y+35))
for d in b.GetDrawings():
 if hasattr(d,'GetText'):
  m={'NOT ROUTED':'ENGINEERING DRAFT','AHN-8 REV A.0.9':'AHN-8 A.0.10M','AHN-8  |  REV A.0.9  |  PLACEMENT ONLY - NOT FOR FABRICATION':'AHN-8  |  REV A.0.10M  |  NOT FOR FABRICATION'}
  if d.GetText() in m:d.SetText(m[d.GetText()])
tb=b.GetTitleBlock();tb.SetRevision('A.0.10M');b.SetTitleBlock(tb)
# Draw only an annotation on User.Drawings, not a physical board outline or copper keepout.
for x0,y0,x1,y1 in [(19.5,71.5,.5,71.5),(19.5,91.5,.5,91.5),(17.0,81.5,1.0,81.5),(1,81.5,4,79.8),(1,81.5,4,83.2)]:
 s=p.PCB_SHAPE(b);s.SetShape(p.SHAPE_T_SEGMENT);s.SetLayer(p.Dwgs_User);s.SetStart(vec(x0,y0));s.SetEnd(vec(x1,y1));s.SetWidth(p.FromMM(.18));b.Add(s)
p.SaveBoard(str(root/'AHN-8_RevA.kicad_pcb'),b)
