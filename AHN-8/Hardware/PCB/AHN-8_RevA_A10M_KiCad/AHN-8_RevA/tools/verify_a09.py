#!/usr/bin/env python3
"""Check the staged, saved PCB against the imported A.0.8 schematic; requires KiCad's Python."""
import pathlib,xml.etree.ElementTree as ET,csv,json,math,collections,re,pcbnew as p
here=pathlib.Path(__file__).resolve().parent
root=here/'AHN-8_RevA' if (here/'AHN-8_RevA').is_dir() else here.parent
sch=ET.parse(root/'AHN-8_RevA_netlist.xml').getroot()
expected={c.get('ref'):c for c in sch.findall('components/comp')}
nets={(n.get('ref'),n.get('pin')):v.get('name') for v in sch.findall('nets/net') for n in v.findall('node')}
b=p.LoadBoard(str(root/'AHN-8_RevA.kicad_pcb'))
assert b.GetCopperLayerCount()==2
assert abs(p.ToMM(b.GetDesignSettings().GetBoardThickness())-1.6)<1e-6
assert len(list(b.GetTracks()))==0 and len(list(b.Zones()))==0
fps={f.GetReference():f for f in b.GetFootprints()}
assert set(fps)==set(expected)|{'H1','H2','H3','H4'}
def norm(n):return n.replace('{slash}','/')
pad_pairs=set()
for ref,c in expected.items():
 f=fps[ref]
 assert f.GetFPIDAsString()==c.findtext('footprint'),(ref,f.GetFPIDAsString())
 assert f.GetValue()==c.findtext('value'),ref
 assert f.GetPath().AsString()==c.find('sheetpath').get('tstamps')+c.findtext('tstamps')
 for pad in f.Pads():
  if not pad.GetNumber():continue
  key=ref,pad.GetNumber()
  assert key in nets,(key,pad.GetNetname())
  assert norm(pad.GetNetname())==norm(nets[key]),(key,pad.GetNetname(),nets[key])
  pad_pairs.add(key)
assert pad_pairs==set(nets)
for r in ['H1','H2','H3','H4']:
 f=fps[r];assert f.GetAttributes() & p.FP_BOARD_ONLY
 assert len(list(f.Pads()))==1
 pad=next(iter(f.Pads()));assert pad.GetAttribute()==p.PAD_ATTRIB_NPTH
 assert abs(p.ToMM(pad.GetDrillSize().x)-3.2)<.00001
geo=json.load(open(root/'A09_Placement_Geometry.json')); pos=geo['positions'];ox,oy=geo['origin_absolute_mm']
assert set(pos)==set(fps)
def bbox(f):
 boxes=[a.GetBoundingBox() for a in f.GraphicalItems() if a.GetLayer()==p.F_CrtYd]
 return (p.ToMM(min(a.GetLeft() for a in boxes))-ox,p.ToMM(min(a.GetTop() for a in boxes))-oy,p.ToMM(max(a.GetRight() for a in boxes))-ox,p.ToMM(max(a.GetBottom() for a in boxes))-oy)
def overlap(a,b):
 return a[0]<b[2] and a[2]>b[0] and a[1]<b[3] and a[3]>b[1]
def gap(a,b):
 return math.hypot(max(0,a[0]-b[2],b[0]-a[2]),max(0,a[1]-b[3],b[1]-a[3]))
bbs={r:bbox(f) for r,f in fps.items()}
min_gap=min(gap(a,bb) for i,(r,a) in enumerate(bbs.items()) for k,bb in list(bbs.items())[i+1:])
assert min_gap>=0.169
for i,(r,a) in enumerate(bbs.items()):
 assert not any(overlap(a,bb) for k,bb in list(bbs.items())[i+1:])
 for q in geo['reservations']:
  if r not in q['allowed']:assert not overlap(a,q['rectangle_mm']),(r,q['name'])
 if r not in {'J8','J9','J10','J11','J12'}:
  assert a[0]>=.5 and a[1]>=.5 and a[2]<=159.5 and a[3]<=99.5,(r,a)
 # All copper pad bounding boxes stay inside board (unplated/paste-only ignored separately).
 for pad in fps[r].Pads():
  if not pad.GetNumber() or pad.GetAttribute()==p.PAD_ATTRIB_NPTH:continue
  bb=pad.GetBoundingBox()
  xx=(p.ToMM(bb.GetLeft())-ox,p.ToMM(bb.GetTop())-oy,p.ToMM(bb.GetRight())-ox,p.ToMM(bb.GetBottom())-oy)
  assert xx[0]>=.5 and xx[1]>=.5 and xx[2]<=159.5 and xx[3]<=99.5,(r,pad.GetNumber(),xx)
# Exact outline centerline, not including stroke thickness.
edges=[g for g in b.GetDrawings() if g.GetLayer()==p.Edge_Cuts]
assert len(edges)==4
points={(round(p.ToMM(a.x)-ox,6),round(p.ToMM(a.y)-oy,6)) for g in edges for a in [g.GetStart(),g.GetEnd()]}
assert points=={(0,0),(160,0),(160,100),(0,100)}
for a,z,d in [('J3','J4',22.8169),('J5','J6',17.78)]:
 assert abs(p.ToMM(fps[z].GetPosition().x-fps[a].GetPosition().x)-d)<1e-5
 assert fps[z].GetPosition().y==fps[a].GetPosition().y
# DRC classifies every reported clearance problem by whether different footprints are involved.
dr=json.load(open(root/'A09_DRC.json'))
assert not dr['schematic_parity']
clearances=[v for v in dr['violations'] if v['type']=='clearance']
per=collections.Counter();categories=collections.Counter();cross=[]
for v in clearances:
 refs=[re.search(r' of (\w+) ',i['description']).group(1) for i in v['items']]
 if len(set(refs))==1:
  per[refs[0]]+=1;categories[fps[refs[0]].GetFPIDAsString()]+=1
 else:cross.append(v)
assert not cross
with open(root/'A09_Clearance_Findings.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow(['Footprint type','Reference','Required mm','Actual mm','DRC severity','Item 1','Item 2','Disposition'])
 for v in clearances:
  a,b1=v['items'];ref=re.search(r' of (\w+) ',a['description']).group(1)
  m=re.search(r'clearance ([0-9.]+) mm; actual ([0-9.]+) mm',v['description'])
  w.writerow([fps[ref].GetFPIDAsString(),ref,*m.groups(),v['severity'],a['description'],b1['description'],'Open: validate manufacturer land-pattern and fabricator pad spacing; no rule exception applied'])
summary={
 'schematic_components':len(expected),'mechanical_holes':4,'total_footprints':len(fps),
 'unique_numbered_pin_identities':len(pad_pairs),'physical_pads_including_paste_NPTH':sum(len(list(f.Pads())) for f in fps.values()),
 'nets_including_singleton_NC':len(sch.findall('nets/net')),'copper_layers':2,'thickness_mm':1.6,'outline_mm':[160,100],
 'minimum_courtyard_bbox_gap_mm':round(min_gap,3),'courtyard_collisions':0,
 'module_reservation_collisions':0,'inter_footprint_copper_clearance_violations':len(cross),
 'schematic_parity_issues':len(dr['schematic_parity']),'unconnected_items':len(dr['unconnected_items']),
 'clearance_violations':len(clearances),'clearance_by_footprint':dict(categories),
 'other_drc_violations':len(dr['violations'])-len(clearances),'tracks':0,'zones':0,
}
(root/'A09_Validation.json').write_text(json.dumps(summary,indent=2))
print(json.dumps(summary,indent=2))
# Pad-geometry export for actual-position overview (not a manufacturing output).
glyphs=[]
for ref,f in fps.items():
 pads=[]
 for pd in f.Pads():
  if not pd.GetNumber() and pd.GetAttribute()!=p.PAD_ATTRIB_NPTH:continue
  xy=pd.GetPosition();s=pd.GetSize();drill=pd.GetDrillSize()
  pads.append({'x':p.ToMM(xy.x)-ox,'y':p.ToMM(xy.y)-oy,'w':p.ToMM(s.x),'h':p.ToMM(s.y),'ang':pd.GetOrientationDegrees(),'drill_x':p.ToMM(drill.x),'drill_y':p.ToMM(drill.y),'shape':str(pd.GetShape()),'number':pd.GetNumber(),'npth':pd.GetAttribute()==p.PAD_ATTRIB_NPTH})
 glyphs.append({'ref':ref,'box':bbs[ref],'pads':pads,'value':f.GetValue(),'footprint':f.GetFPIDAsString()})
(root/'A09_Preview_Geometry.json').write_text(json.dumps(glyphs,separators=(',',':')))
