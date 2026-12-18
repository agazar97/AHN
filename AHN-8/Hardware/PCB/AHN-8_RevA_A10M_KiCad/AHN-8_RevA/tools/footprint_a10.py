#!/usr/bin/python3
import pcbnew as p, re, pathlib, math
root=pathlib.Path(__file__).resolve().parent.parent
b=p.LoadBoard(str(root/'AHN-8_RevA.kicad_pcb'))
spec=[('Package_TO_SOT_SMD','SOT-553','TI_DRL0005A',.67,.30,.74),('Package_SO','VSSOP-8_2.3x2mm_P0.5mm','TI_DCU0008A',.85,.30,1.55)]
for lib,old,new,w,h,x in spec:
 path=pathlib.Path('/usr/share/kicad/footprints')/(lib+'.pretty')/(old+'.kicad_mod')
 s=path.read_text().replace('(footprint "'+old+'"','(footprint "'+new+'"',1)
 def fix(m):
  a=m[0]
  a=re.sub(r'\(at (-?[\d.]+) (-?[\d.]+)\)',lambda t:f'(at {math.copysign(x,float(t[1])):.3f} {t[2]})',a)
  a=re.sub(r'\(size [\d.]+ [\d.]+\)',f'(size {w} {h})',a)
  a=re.sub(r'\(roundrect_rratio [\d.]+\)',f'(roundrect_rratio {0.05/h:.8f})\n\t\t(solder_mask_margin 0.025)',a)
  return a
 s=re.sub(r'\(pad "\d+" smd roundrect[\s\S]*?\n\t\)',fix,s)
 (root/'AHN8_RevA.pretty'/(new+'.kicad_mod')).write_text(s)
 oldid=lib+':'+old; newid='AHN8_RevA:'+new
 for path in [*root.glob('*.kicad_sch'),root/'AHN-8_RevA_netlist.xml',root/'AHN-8_RevA_DigiKey_BOM.csv']:
  txt=path.read_text()
  if oldid in txt:path.write_text(txt.replace(oldid,newid))
 for f in b.GetFootprints():
  if f.GetFPIDAsString()!=oldid:continue
  # Transform pad displacement in footprint coordinates, preserving identity/path/net.
  f.SetFPID(p.LIB_ID('AHN8_RevA',new))
  a=f.GetOrientation().AsRadians()
  for pd in f.Pads():
   pos=pd.GetPosition()-f.GetPosition()
   u=p.ToMM(pos.x)*math.cos(a)-p.ToMM(pos.y)*math.sin(a)
   delta=math.copysign(x,u)-u
   pd.SetPosition(pd.GetPosition()+p.VECTOR2I(p.FromMM(delta*math.cos(a)),p.FromMM(-delta*math.sin(a))))
   pd.SetSize(p.VECTOR2I(p.FromMM(w),p.FromMM(h)))
   pd.SetRoundRectRadiusRatio(.05/h)
   pd.SetLocalSolderMaskMargin(p.FromMM(.025))
p.SaveBoard(str(root/'AHN-8_RevA.kicad_pcb'),b)
