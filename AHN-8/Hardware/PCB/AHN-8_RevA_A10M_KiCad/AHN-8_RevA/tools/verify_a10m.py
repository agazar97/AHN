#!/usr/bin/python3
import pcbnew as p, pathlib, json, csv, collections, math
root=pathlib.Path(__file__).resolve().parent.parent
b=p.LoadBoard(str(root/'AHN-8_RevA.kicad_pcb'))
d=json.load(open(root/'A10M_DRC.json'));assert not d['violations'];assert not d['schematic_parity'];assert len(d['unconnected_items'])==406
tracks=list(b.GetTracks());nv=sum(isinstance(t,p.PCB_VIA) for t in tracks);assert nv==59 and len(tracks)-nv==2223
fps={f.GetReference():f for f in b.GetFootprints()};assert len(fps)==230
no_models=[];files=collections.Counter();model_instances=0
for ref,f in fps.items():
 ms=list(f.Models())
 if not ms:no_models.append(ref)
 for m in ms:
  path=m.m_Filename
  assert path.startswith('${KIPRJMOD}/models_3d/'),(ref,path)
  filename=root/path.removeprefix('${KIPRJMOD}/')
  assert filename.stat().st_size>1000
  with open(filename,'rb') as f1:assert f1.read(14).startswith(b'ISO-10303-21')
  files[str(filename.name)]+=1;model_instances+=1
assert set(no_models)=={f'H{i}' for i in range(1,5)}|{f'TP{i}' for i in range(1,15)}
assert len(files)==36
old=root.parent.parent/'kicad-stage-10'/'AHN-8_RevA'/'AHN-8_RevA.kicad_pcb'
def xy(v):return (int(v.x),int(v.y))
def tkey(t):
 if isinstance(t,p.PCB_VIA):return ('via',t.GetNetname(),xy(t.GetPosition()),t.GetWidth(p.F_Cu),t.GetDrillValue())
 return ('trace',t.GetNetname(),int(t.GetLayer()),xy(t.GetStart()),xy(t.GetEnd()),t.GetWidth())
if old.exists():
 o=p.LoadBoard(str(old))
 assert collections.Counter(map(tkey,o.GetTracks()))==collections.Counter(map(tkey,tracks))
 oldf={f.GetReference():f for f in o.GetFootprints()}
 for ref,f in fps.items():
  g=oldf[ref];assert f.GetFPIDAsString()==g.GetFPIDAsString()
  assert collections.Counter((a.GetNumber(),a.GetNetname()) for a in f.Pads())==collections.Counter((a.GetNumber(),a.GetNetname()) for a in g.Pads())
  if ref!='BT1':assert f.GetPosition()==g.GetPosition() and f.GetOrientationDegrees()==g.GetOrientationDegrees()
def xy_mm(v):return (round(p.ToMM(v.x)-35,6),round(p.ToMM(v.y)-35,6))
f=fps['BT1'];assert xy_mm(f.GetPosition())==(19.5,81.5);assert f.GetOrientationDegrees()%360==270
# Report actual placement and model references rather than rewriting the historical A10 report.
with open(root/'A10M_Placement_and_Models.csv','w') as f1:
 w=csv.writer(f1);w.writerow(['Ref','X mm from board left','Y mm from board top','Degrees CCW','Model paths'])
 for r,f in sorted(fps.items()):w.writerow([r,*xy_mm(f.GetPosition()),f.GetOrientationDegrees()%360,'; '.join(m.m_Filename for m in f.Models())])
summary={'board_mm':[160,100],'layers':b.GetCopperLayerCount(),'footprints':len(fps),'tracks':len(tracks)-nv,'vias':nv,'modified_component_positions':['BT1'],'copper_unchanged_vs_A10':old.exists(),'drc_violations':len(d['violations']),'unconnected_items':len(d['unconnected_items']),'schematic_parity':len(d['schematic_parity']),'local_STEP_files':len(files),'model_instances':model_instances,'footprints_with_models':len(fps)-len(no_models),'intentional_no_model_refs':sorted(no_models),'battery_center_mm':[19.5,81.5],'battery_orientation_degrees_CCW':270,'battery_nominal_slide_corridor_y_mm':[71.5,91.5],'model_accuracy':'Independently generated mechanical approximations; not exact supplier STEP/qualified enclosure envelopes.'}
(root/'A10M_Validation.json').write_text(json.dumps(summary,indent=2));print(json.dumps(summary,indent=2))
