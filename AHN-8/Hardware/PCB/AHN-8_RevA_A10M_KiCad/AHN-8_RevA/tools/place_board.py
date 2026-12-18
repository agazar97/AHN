#!/usr/bin/env python3
"""AHN-8 A.0.9 preliminary placement. Run with KiCad Python /usr/bin/python3."""
import pcbnew as p
import xml.etree.ElementTree as ET
import pathlib, math, csv, collections, json, re, sys
root=pathlib.Path(__file__).resolve().parent.parent
netlist=ET.parse(root/'AHN-8_RevA_netlist.xml').getroot()
libroot=pathlib.Path('/usr/share/kicad/footprints')
OUT=root/'AHN-8_RevA.kicad_pcb'
origin=(35,35)
def mm(x):return p.FromMM(float(x))
def xy(x,y):return p.VECTOR2I(mm(x),mm(y))
def bp(x,y):return xy(x+origin[0],y+origin[1])
def torel(v):return (p.ToMM(v.x)-origin[0],p.ToMM(v.y)-origin[1])
def crtyd(f):
    boxes=[a.GetBoundingBox() for a in f.GraphicalItems() if a.GetLayer()==p.F_CrtYd]
    if not boxes: raise ValueError(f'No courtyard {f.GetReference()}')
    return tuple(p.ToMM(v) for v in (min(z.GetLeft() for z in boxes),min(z.GetTop() for z in boxes),max(z.GetRight() for z in boxes),max(z.GetBottom() for z in boxes)))
b=p.BOARD(); b.SetCopperLayerCount(2); b.GetDesignSettings().SetBoardThickness(mm(1.6))
tb=b.GetTitleBlock();tb.SetTitle('AHN-8 Rev A | Preliminary motherboard placement');tb.SetRevision('A.0.9');tb.SetDate('2026-12-18');tb.SetComment(0,'PLACEMENT ONLY - NOT FOR FABRICATION');b.SetTitleBlock(tb)
# The printed title block is set again directly via project metadata if needed.
comps={c.attrib['ref']:c for c in netlist.findall('components/comp')}
nets={n.attrib['name']:n for n in netlist.findall('nets/net')}
netof={(node.attrib['ref'],node.attrib['pin']):name for name,n in nets.items() for node in n.findall('node')}
netobjs={}
for name in nets:
    internal_name=name.replace('INT/SQW','INT{slash}SQW') if name.startswith('unconnected-') else name
    n=p.NETINFO_ITEM(b,internal_name);b.Add(n);netobjs[name]=n
footprints={}; data={}; instances={}; groups={}
# Store canonical XML net names and actual pin positions, including isolated NC nets.
def load(ref,ident,value,schematic=None):
    lib,name=ident.split(':',1)
    path=root/(lib+'.pretty') if lib=='AHN8_RevA' else libroot/(lib+'.pretty')
    f=p.FootprintLoad(str(path),name)
    if f is None: raise ValueError(ident)
    f.SetFPIDAsString(ident); f.SetReference(ref);f.SetValue(value); f.SetLayer(p.F_Cu)
    f.SetPosition(xy(0,0)); f.SetOrientationDegrees(0)
    if schematic is not None:
        path=schematic.find('sheetpath').get('tstamps')+schematic.findtext('tstamps')
        f.SetPath(p.KIID_PATH(path))
        for field in schematic.findall('fields/field'):
            key=field.get('name'); val=field.text or ''
            if key=='Footprint':continue
            if key=='Datasheet': fld=f.GetField(p.FIELD_T_DATASHEET)
            elif key=='Description': fld=f.GetField(p.FIELD_T_DESCRIPTION)
            else:
                fld=p.PCB_FIELD(f,p.FIELD_T_USER,key);f.Add(fld)
            fld.SetText(val);fld.SetVisible(False);fld.SetLayer(p.F_Fab)
    else:
        f.SetAttributes(f.GetAttributes()|p.FP_BOARD_ONLY|p.FP_EXCLUDE_FROM_BOM|p.FP_EXCLUDE_FROM_POS_FILES)
    b.Add(f);footprints[ref]=f
    if schematic is not None:
        for pad in f.Pads():
            pn=pad.GetNumber()
            if pn and (ref,pn) in netof:pad.SetNet(netobjs[netof[ref,pn]])
    # Cache angle-specific bounding boxes and pad locations using actual library geometry.
    data[ref]={}
    for ang in [0,90,180,270]:
        f.SetOrientationDegrees(ang)
        bb=crtyd(f)
        pp=[(pad.GetNumber(),p.ToMM(pad.GetPosition().x),p.ToMM(pad.GetPosition().y),netof.get((ref,pad.GetNumber()))) for pad in f.Pads() if pad.GetNumber()]
        data[ref][ang]=(bb,pp)
    f.SetOrientationDegrees(0)
    return f
for ref,c in comps.items():
    groups[ref]=c.find('sheetpath').get('names').strip('/')
    load(ref,c.findtext('footprint'),c.findtext('value'),c)
for i in range(1,5):
    ref=f'H{i}';groups[ref]='Mechanical'
    load(ref,'MountingHole:MountingHole_3.2mm_M3','M3 NPTH')
def shifted(bb,x,y):return (bb[0]+x,bb[1]+y,bb[2]+x,bb[3]+y)
def intersects(a,z,gap=0):return a[0]<z[2]+gap and a[2]>z[0]-gap and a[1]<z[3]+gap and a[3]>z[1]-gap
# Conservative module/body/access rectangles. Keep these out of the copper zone rules: board area is
# usable for signals under sockets, but not components; verify heights and cable fit after modules arrive.
reservations=[
 ('Nano module', (48.5,10,76.4,82), {'J3','J4'}),
 ('Nano USB-C access',(53,0,72,10),set()),
 ('Nano HDMI access',(53,82,72,100),set()),
 ('Pico module and USB cable access',(87.7,0,112.1,57.2),{'J5','J6'}),
]
placed={}; occ={}; netpoints=collections.defaultdict(list)
def valid(ref,x,y,ang,spacing=.17):
    q=shifted(data[ref][ang][0],x,y)
    # Right-angle USB and line-out noses purposely project past board edge, not pads.
    maxX=162.0 if ref in ['J8','J9','J10','J11'] else 159.5
    maxY=104.5 if ref=='J12' else 99.5
    if q[0]<.5 or q[1]<.5 or q[2]>maxX or q[3]>maxY:return False
    if any(intersects(q,bb,spacing) for k,bb in occ.items()):return False
    if any(ref not in allow and intersects(q,bb,spacing) for name,bb,allow in reservations):return False
    return True
def place(ref,x,y,ang=0,strict=True):
    if strict and not valid(ref,x,y,ang):
        q=shifted(data[ref][ang][0],x,y)
        bad=[k for k,bb in occ.items() if intersects(q,bb,.17)]
        bad+=[name for name,bb,allow in reservations if ref not in allow and intersects(q,bb,.17)]
        raise ValueError(f'Placement conflict {ref} {(x,y,ang)} {q} {bad}')
    f=footprints[ref]; f.SetOrientationDegrees(ang);f.SetPosition(bp(x,y))
    f.Value().SetVisible(False)
    placed[ref]=(x,y,ang);occ[ref]=shifted(data[ref][ang][0],x,y)
    for pin,px,py,n in data[ref][ang][1]:
        if n:netpoints[n].append((ref,pin,x+px,y+py))
def padpoint(ref,pin):
    x,y,a=placed[ref]
    arr=[(px+x,py+y) for pn,px,py,n in data[ref][a][1] if pn==str(pin)]
    if not arr: return x,y
    return tuple(sum(z[i] for z in arr)/len(arr) for i in [0,1])
# Fixed mechanical anchors and major components. Coordinates in local mm, +Y down.
for ref,x,y,a in [
 ('H1',4.5,4.5,0),('H2',155.5,4.5,0),('H3',4.5,95.5,0),('H4',155.5,95.5,0),
 ('J3',51,13.55,0),('J4',73.8169,13.55,0),
 ('J5',91,5.8,0),('J6',108.78,5.8,0),
 ('J8',154.55,17,90),('J9',154.55,39,90),('J10',154.55,61,90),('J11',154.55,83,90),
 ('J12',96,98.2,90),('J13',7,37,0),('J14',81,11,0),
 ('J1',13,8,0),('F1',6,20,0),('BT1',19.5,85,90),
 ('U16',38,81,0),('U17',34,97,90),
 ('JP1',44,5,0),('J2',24,7,90),
 ('U1',35,19,0),('C2',33,8,0),('U2',24,29,0),('L1',34,29,0),
 ('U18',38,42,180),('U19',38,59,180),
 ('U20',18,34,0),('U21',18,40,0),('U22',39,69,0),('U23',32,69,0),
 ('J7',116,5,270),('U4',125,40,180),('U5',83,49,0),('U6',117,30,0),('U7',116,43,0),
 ('U8',138,13,180),('U9',138,35,180),('U10',138,57,180),('U11',138,79,180),
 ('U13',83,63,0),('U12',99,73,90),('U14',113,73,0),('U15',108,81,0),('U3',82,75,0),
 ('U24',82,32,0),('U25',82,40,0),
 ]:place(ref,x,y,a)
# Regions bound center candidates; courtyard collision respected globally.
regions={
 'power':(4,2,47.5,36),
 'nano_power':(41,2,48,13),
 'exp':(14,32,47,73),
 'rtc':(27,74,47,99),
 'fp':(77,2,87.6,57),
 'hub':(112.3,12,143,69),
 'pico_pwr':(112.3,1,142,24),
 'usb1':(112.3,7,143.5,27.5),
 'usb2':(112.3,28,143.5,49.5),
 'usb3':(113,50,143.5,71.5),
 'usb4':(122,72,143.5,92),
 'audio':(77,57.5,122,98.5),
}
# Prefer near exact pin, and score short connections to the other already-placed relevant pads.
# Generic rails carry much less attraction than point-to-point nets to avoid clustering all bypass caps together.
rails={'/GND','/+5V_SYS','/+3V3_DIG','/+3V3_AUDIO','/NANO_3V3_REF','/RP2040 and four-port hub/PICO_3V3_REF'}
def auto(ref,region,anchor,pin=None,preferred=None,angles=(0,90,180,270)):
    if ref in placed:return
    if preferred is not None:tx,ty=preferred
    else:tx,ty=padpoint(anchor,pin) if pin is not None else placed[anchor][:2]
    region=regions[region] if isinstance(region,str) else region
    # search compact local grid with sorted proximity, using all rotations. Avoid distant fallback.
    xmin,ymin,xmax,ymax=region
    candidates=[]
    st=.5
    for ix in range(math.ceil(xmin/st),math.floor(xmax/st)+1):
        for iy in range(math.ceil(ymin/st),math.floor(ymax/st)+1):
            x=ix*st;y=iy*st
            d=math.hypot(x-tx,y-ty)
            candidates.append((d,x,y))
    candidates.sort()
    best=None
    for d,x,y in candidates:
        if best and d>best[0]+2:break
        for a in angles:
            if not valid(ref,x,y,a):continue
            score=d
            for pn,dx,dy,n in data[ref][a][1]:
                if not n or n not in netpoints:continue
                points=netpoints[n]
                anchored=[(r,pin1,px,py) for r,pin1,px,py in points if r==anchor and (pin is None or pin1==str(pin))]
                if anchored: score+=.48*min(math.hypot(x+dx-px,y+dy-py) for _,_,px,py in anchored)
                elif n not in rails and not n.startswith('unconnected-'):
                    score+=.22*min(math.hypot(x+dx-px,y+dy-py) for _,_,px,py in points)
            if best is None or score<best[0]:best=(score,x,y,a)
    if best is None:raise ValueError(f'No space for {ref} in {region}')
    place(ref,*best[1:])
# Primary power loops first. C6/U2 IN, C7 U2 BST/SW, L1 C8/C9. Supervisor setting networks around U1.
for r,anc,pin in [('C7','U2',6),('C6','U2',3),('C8','L1',2),('C9','L1',2),('C3','U1',6),('C4','U1',7),('C5','U1',10),('R8','U1',9),('R1','U1',1),('R2','R1',2),('R3','U1',2),('R4','R3',2),('R5','U1',4),('R6','R5',2),('R7','U1',3),('D1','F1',2),('C1','U1',5),('R9','U1',6),('D2','R9',2)]:
    auto(r,'power',anc,pin)
for r,anc,pin in [('TP1','U1',6),('TP2','U1',3),('TP3','J1',2),('TP4','L1',2),('TP6','JP1',2)]:
    auto(r,'power',anc,pin)
auto('D3','pico_pwr','J6',2)
auto('TP7','pico_pwr','D3',1)
# USB downstream port switch networks. Put ESD beside USB D pins and bulk capacitors beside VBUS.
for i in range(4):
    port=f'J{8+i}'; switch=f'U{8+i}'; reg=f'usb{i+1}'
    auto(f'D{4+i}',reg,port,2)
    auto(f'C{29+3*i}',reg,port,1)
    auto(f'C{30+3*i}',reg,switch,1)
    auto(f'C{28+3*i}',reg,switch,5)
    auto(f'R{23+i}',reg,switch,4)
    auto(f'R{27+i}',reg,switch,3)
# hub crystal and 8 decouplers, bias and config near their associated pins.
auto('Y1','hub','U4',32)
auto('C21','hub','Y1',1)
auto('C22','hub','Y1',3)
for r,pin in [('C12',14),('C13',34),('C14',5),('C15',10),('C16',15),('C17',23),('C18',29),('C19',36),('C20',23),('R14',35),('R10',24),('R11',25),('R12',28),('R13',22),('R15',26),('R21',27)]:
    auto(r,'hub','U4',pin)
for r,anc,pin in [('C23','U7',6),('C26','U6',3),('C27','U6',7),('R20','U6',5),('R22','U6',4)]:
    auto(r,'hub',anc,pin)
for r,anc,pin in [('C24','U5',3),('C25','U5',7),('R16','U5',5),('R17','U5',4),('R18','U5',1),('R19','U5',8)]:
    auto(r,'fp',anc,pin)
# Audio local regulator, translator, charge pump, DAC supplies and output filter.
for r,anc,pin in [('C10','U3',1),('C11','U3',5),('C48','U12',2),('C49','U12',5),('C50','U12',18),('C45','U12',1),('C46','U12',8),('C47','U12',20),('C41','U12',1),('C42','U12',8),('C43','U12',20),('C40','U13',1),('C44','U13',14),('C52','U14',6),('C55','U15',5),('R40','U14',1),('R42','U14',5),('R43','R42',2),('C51','U14',5),('R41','U15',1),('R31','U13',2),('R32','U13',3),('R33','U13',4),('R34','U13',13),('R35','U13',12),('R36','U13',11),('R37','U12',13),('R38','U12',15),('R39','U12',14),('R44','U12',6),('R45','U12',7),('D8','J12','T'),('D9','J12','R'),('C53','R44',2),('C54','R45',2),('TP5','U3',5),('TP8','U12',17),('TP9','R44',2),('TP10','R45',2)]:
    auto(r,'audio',anc,pin)
# Expansion control/decoupling and channel-wise ESD and series resistor geometry.
for r,anc,pin in [('C62','U20',1),('C63','U20',6),('C64','U21',1),('C65','U21',6),('R68','U20',5),('R69','U21',5),('R70','U20',4),('R71','U21',4),('C58','U18',20),('C59','U19',20),('C60','U22',6),('C61','U23',5),('R72','U22',1),('R73','U23',4),('R65','U19',5),('R66','U19',6),('R67','U19',7)]:
    auto(r,'exp',anc,pin)
# Protect connector-facing nets before filling the expansion region with series resistors.
for i in range(10,18):
    r=f'D{i}'; pins=[]
    for pn,dx,dy,n in data[r][0][1]:
        if n and n in netpoints and n!='/GND':
            pins.extend([(px,py) for rr,pin,px,py in netpoints[n] if rr=='J13'])
    target=(16,sum(y for x,y in pins)/len(pins)) if pins else (16,47+2*(i-10))
    auto(r,'exp','J13',preferred=target)
for i in range(49,65):
    ref=f'R{i}'; anc='U18' if i<=56 else 'U19';pin=18-(i-49) if i<=56 else 18-(i-57)
    auto(ref,'exp',anc,pin)
for r,anc,pin in [('TP11','U20',4),('TP12','U21',4),('TP13','U22',1),('TP14','U23',4)]:auto(r,'exp',anc,pin)
# RTC and EEPROM.
for r,anc,pin in [('C56','U16',2),('C57','U17',8),('R46','U16',15),('R47','U16',16),('JP2','U17',7),('R48','U17',7)]:auto(r,'rtc',anc,pin)
# Front panel input/indicator.
for r,anc,pin in [('C66','U24',5),('C67','U25',5),('R76','U24',2),('R77','U25',2),('R79','U24',4),('R80','U25',4),('D18','J14',1),('D19','J14',5),('D20','J14',9),('R74','D18',3),('R75','D18',5),('R78','J14',5)]:auto(r,'fp',anc,pin)
assert set(footprints)==set(placed), sorted(set(footprints)-set(placed))
# Board outline + nonfabrication review drawing.
def line(x1,y1,x2,y2,layer,width=.12):
    sh=p.PCB_SHAPE(b);sh.SetShape(p.SHAPE_T_SEGMENT);sh.SetStart(bp(x1,y1));sh.SetEnd(bp(x2,y2));sh.SetLayer(layer);sh.SetWidth(mm(width));b.Add(sh)
def rect(bbox,layer,width=.12):
    x1,y1,x2,y2=bbox
    for a,c,d,e in [(x1,y1,x2,y1),(x2,y1,x2,y2),(x2,y2,x1,y2),(x1,y2,x1,y1)]:line(a,c,d,e,layer,width)
rect((0,0,160,100),p.Edge_Cuts,.05)
for title,bb,allow in reservations:rect(bb,p.Dwgs_User,.15)
def label(t,x,y,size,layer=p.Dwgs_User,ang=0):
    a=p.PCB_TEXT(b);a.SetText(t);a.SetTextSize(xy(size,size));a.SetTextThickness(mm(max(.12,size*.13)));a.SetPosition(bp(x,y));a.SetLayer(layer);a.SetTextAngle(p.EDA_ANGLE(ang,p.DEGREES_T));b.Add(a)
# Assembly-only labels are on Dwgs.User: module bodies/access, subsystem grouping and revision.
label('TANG NANO 9K',62.4,44,2.2,ang=90)
label('PICO H',99.9,30,2,ang=90)
label('USB-C DEBUG',62.4,5,1.15)
label('HDMI ACCESS',62.4,95,1.15)
label('AHN-8  |  REV A.0.9  |  PLACEMENT ONLY - NOT FOR FABRICATION',80,-3,1.5)
# Silkscreen placement: small but readable refs on empty courtyard-neighbor regions.
# Optimize reference text to avoid other courtyards, pad openings and other refs. 
# Existing footprint silk outlines are still checked by actual DRC.
text_occ=[]
for ref in sorted(placed,key=lambda r: (r[0] not in 'JUFH', r)):
    f=footprints[ref];bbox=occ[ref];x,y,a=placed[ref]
    t=f.Reference();t.SetTextAngle(p.EDA_ANGLE(0,p.DEGREES_T))
    sz=.8 if ref[0] in 'RC' else .85
    t.SetTextSize(xy(sz,sz));t.SetTextThickness(mm(.13))
    # p.GetBoundingBox actual text center may offset; estimate box conservatively.
    w=max(1.8,len(ref)*sz*.92);h=sz*1.65
    cx=(bbox[0]+bbox[2])/2;cy=(bbox[1]+bbox[3])/2
    can=[]
    for d in [.75,1.25,1.75,2.5,3.5,4.5]:
      for xx,yy in [(cx,bbox[1]-d),(cx,bbox[3]+d),(bbox[0]-w/2-d,cy),(bbox[2]+w/2+d,cy),(bbox[0],bbox[1]-d),(bbox[2],bbox[3]+d)]:
        bb=(xx-w/2,yy-h/2,xx+w/2,yy+h/2)
        if bb[0]<.5 or bb[1]<.5 or bb[2]>159.5 or bb[3]>99.5:continue
        if any(intersects(bb,z,.1) for z in occ.values()) or any(intersects(bb,z,.12) for z in text_occ):continue
        can.append((xx,yy,bb));break
      if can:break
    if can:
      xx,yy,bb=can[0];t.SetPosition(bp(xx,yy));t.SetVisible(True);text_occ.append(bb)
    else:t.SetVisible(False)
# Visible board revision and USB port identifiers in available gaps; use review layer for other annotations.
label('AHN-8 REV A.0.9',27,2,1.1,p.F_SilkS)
label('NOT ROUTED',118,95,1.0,p.F_SilkS)
for i,y in enumerate([17,39,61,83],1):label(f'USB {i}',151,y+9.7,.85,p.Dwgs_User)
# Preserve exact module pin row pitch and all positions; no tracks/zones or Gerbers yet.
b.BuildListOfNets()
p.SaveBoard(str(OUT),b)
with (root/'A09_Placement.csv').open('w',newline='') as f:
    w=csv.writer(f);w.writerow(['Ref','Sheet or function','Footprint','X mm (board left)','Y mm (board top)','Rotation degrees CCW','Side','Courtyard left','Courtyard top','Courtyard right','Courtyard bottom','Reference visible'])
    for ref in sorted(placed,key=lambda r:(re.match(r'[A-Z]+',r).group(),int(re.search(r'\d+',r).group()))):
        x,y,a=placed[ref];w.writerow([ref,groups[ref],footprints[ref].GetFPIDAsString(),x,y,a,'Top',*[round(v,3) for v in occ[ref]],footprints[ref].Reference().IsVisible()])
with (root/'A09_Placement_Geometry.json').open('w') as f:json.dump({'origin_absolute_mm':origin,'board_mm':[160,100],'reservations':[{'name':name,'rectangle_mm':bb,'allowed':sorted(allow)} for name,bb,allow in reservations],'positions':{r:[*placed[r],*occ[r]] for r in placed}},f,indent=2)
print('SAVED',OUT,'footprints',len(placed),'netlist',len(comps),'nets',len(nets),'refs visible',len(text_occ),'routing',len(b.GetTracks()))
