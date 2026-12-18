#!/usr/bin/python3
import pathlib,xml.etree.ElementTree as ET,csv,json,math,collections,re,pcbnew as p
root=pathlib.Path(__file__).resolve().parent.parent
b=p.LoadBoard(str(root/'AHN-8_RevA.kicad_pcb'))
sch=ET.parse(root/'AHN-8_RevA_netlist.xml').getroot()
expected={c.get('ref'):c for c in sch.findall('components/comp')}
nets={(n.get('ref'),n.get('pin')):v.get('name') for v in sch.findall('nets/net') for n in v.findall('node')}
fps={f.GetReference():f for f in b.GetFootprints()}
assert set(fps)==set(expected)|{'H1','H2','H3','H4'}
assert b.GetCopperLayerCount()==2
assert p.ToMM(b.GetDesignSettings().GetBoardThickness())==1.6
norm=lambda n:n.replace('{slash}','/')
pins=set()
for ref,c in expected.items():
 f=fps[ref]
 assert f.GetFPIDAsString()==c.findtext('footprint'),(ref,f.GetFPIDAsString(),c.findtext('footprint'))
 assert f.GetValue()==c.findtext('value'),ref
 assert f.GetPath().AsString()==c.find('sheetpath').get('tstamps')+c.findtext('tstamps')
 for a in f.Pads():
  if not a.GetNumber():continue
  key=ref,a.GetNumber();assert norm(a.GetNetname())==norm(nets[key]),key;pins.add(key)
assert pins==set(nets)
def xy(v):return [round(p.ToMM(v.x)-35,6),round(p.ToMM(v.y)-35,6)]
def box(a):return [round(p.ToMM(a.GetLeft())-35,6),round(p.ToMM(a.GetTop())-35,6),round(p.ToMM(a.GetRight())-35,6),round(p.ToMM(a.GetBottom())-35,6)]
def court(f):
 boxes=[box(g.GetBoundingBox()) for g in f.GraphicalItems() if g.GetLayer()==p.F_CrtYd]
 return [min(q[0] for q in boxes),min(q[1] for q in boxes),max(q[2] for q in boxes),max(q[3] for q in boxes)]
def overlap(a,z):return a[0]<z[2] and a[2]>z[0] and a[1]<z[3] and a[3]>z[1]
geo=json.load(open(root/'A09_Placement_Geometry.json')); oldrows={r['Ref']:r for r in csv.DictReader(open(root/'A09_Placement.csv'))}
glyphs=[];rows=[]
for ref,f in sorted(fps.items()):
 q=xy(f.GetPosition());rot=f.GetOrientationDegrees()%360;cr=court(f)
 for reserved in geo['reservations']:
  if ref not in reserved['allowed']:assert not overlap(cr,reserved['rectangle_mm']),(ref,reserved['name'])
 row=oldrows[ref].copy()
 for key,val in zip(['Footprint','X mm (board left)','Y mm (board top)','Rotation degrees CCW','Courtyard left','Courtyard top','Courtyard right','Courtyard bottom','Reference visible'],[f.GetFPIDAsString(),*q,rot,*cr,f.Reference().IsVisible()]):row[key]=val
 rows.append(row)
 pads=[]
 for a in f.Pads():
  if not a.IsOnLayer(p.F_Cu) and not a.IsOnLayer(p.B_Cu) and a.GetAttribute()!=p.PAD_ATTRIB_NPTH:continue
  pads.append({'number':a.GetNumber(),'net':a.GetNetname(),'position':xy(a.GetPosition()),'bbox':box(a.GetBoundingBox()),'npth':a.GetAttribute()==p.PAD_ATTRIB_NPTH,'tht':a.GetAttribute()==p.PAD_ATTRIB_PTH})
 glyphs.append({'ref':ref,'sheet':row['Sheet or function'],'position':q,'rotation':rot,'courtyard':cr,'pads':pads})
for i,g in enumerate(glyphs):
 for z in glyphs[i+1:]:assert not overlap(g['courtyard'],z['courtyard']),(g['ref'],z['ref'])
with open(root/'A10_Placement.csv','w') as f:w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
edges=[g for g in b.GetDrawings() if g.GetLayer()==p.Edge_Cuts]
assert len(edges)==4
assert {tuple(xy(q)) for g in edges for q in [g.GetStart(),g.GetEnd()]}=={(0,0),(160,0),(160,100),(0,100)}
d=json.load(open(root/'A10_DRC.json'));assert not d['schematic_parity'];assert not d['violations'], d['violations'][:1]
un=collections.Counter()
for v in d['unconnected_items']:
 m=re.search(r'\[([^\]]+)\]',v['items'][0]['description'])
 if m:un[m[1]]+=1
power=['/Power architecture/VIN_RAW','/Power architecture/VIN_FUSED','/+5V_SYS','/+3V3_DIG','/+3V3_AUDIO','/TANG_5V','/PICO_VSYS','/NANO_3V3_REF','/RP2040 and four-port hub/PICO_3V3_REF','/Expansion header/EXP_5V','/Expansion header/EXP_3V3','/Power architecture/BUCK_SW','/Power architecture/BUCK_BST']+[f'/RP2040 and four-port hub/PORT{i}_VBUS' for i in range(1,5)]
assert all(un[n]==0 for n in power),[(n,un[n]) for n in power if un[n]]
tracks=[];vias=[];stats=collections.defaultdict(lambda:[0,0,0.,[],0])
for t in b.GetTracks():
 n=t.GetNetname();a=stats[n]
 if isinstance(t,p.PCB_VIA):
  vias.append({'net':n,'position':xy(t.GetPosition()),'diameter':p.ToMM(t.GetWidth(p.F_Cu)),'drill':p.ToMM(t.GetDrillValue())});a[1]+=1
 else:
  width=p.ToMM(t.GetWidth());length=p.ToMM(t.GetLength());layer=b.GetLayerName(t.GetLayer())
  tracks.append({'net':n,'a':xy(t.GetStart()),'z':xy(t.GetEnd()),'width':width,'layer':layer});a[0]+=1;a[2]+=length;a[3].append(width)
for n in un:stats[n][4]=un[n]
with open(root/'A10_Net_Routing_Status.csv','w') as f:
 w=csv.writer(f);w.writerow(['Net','Track segments','Vias','Total copper track length mm','Minimum trace mm','Maximum trace mm','Remaining KiCad unconnected items','Core routed rail'])
 for n,(nt,nv,L,widths,missing) in sorted(stats.items()):w.writerow([n,nt,nv,round(L,3),min(widths,default=''),max(widths,default=''),missing,n in power])
summary={'schematic_components':len(expected),'mechanical_holes':4,'footprints':len(fps),'unique_pin_identities':len(pins),'outline_mm':[160,100],'layers':2,'thickness_mm':1.6,'track_segments':len(tracks),'vias':len(vias),'total_track_length_mm':round(sum(v[2] for v in stats.values()),2),'zones':len(list(b.Zones())),'violations':len(d['violations']),'schematic_parity_issues':len(d['schematic_parity']),'unconnected_items':len(d['unconnected_items']),'ground_unconnected_items':un['/GND'],'core_power_nets_closed':len(power),'core_power_nets':power,'unconnected_by_net':dict(un)}
(root/'A10_Validation.json').write_text(json.dumps(summary,indent=2))
(root/'A10_Preview_Geometry.json').write_text(json.dumps({'footprints':glyphs,'tracks':tracks,'vias':vias,'reservations':geo['reservations']},indent=2))
print(json.dumps({k:v for k,v in summary.items() if not isinstance(v,(dict,list))},indent=2))
