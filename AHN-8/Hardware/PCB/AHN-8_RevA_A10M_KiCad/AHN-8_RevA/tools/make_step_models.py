#!/usr/bin/env python3
"""Independent mechanical visualization models; not supplier certification.
CAD coordinates x, y (up), z above carrier. All dimensions in mm.
"""
import cadquery as cq
from pathlib import Path
import json, csv, math
root=Path(__file__).resolve().parent.parent; dest=root/'models_3d';dest.mkdir(exist_ok=True)
metal=cq.Color(.71,.74,.77); gold=cq.Color(.78,.59,.22); black=cq.Color(.10,.115,.13); dark=cq.Color(.16,.18,.20); 
tan=cq.Color(.70,.56,.39); green=cq.Color(.07,.37,.22); white=cq.Color(.87,.86,.81); blue=cq.Color(.12,.25,.58)
def box(x,y,z,dx,dy,dz):return cq.Workplane("XY").box(dx,dy,dz,centered=(True,True,False)).translate((x,y,z)).val()
def cylinder(x,y,z,r,h,dir=(0,0,1)):return cq.Solid.makeCylinder(r,h,cq.Vector(x,y,z),cq.Vector(*dir))
def part(a,sh,color,name):a.add(sh,color=color,name=name)
def save(a,name):
 p=dest/(name+'.step');a.export(str(p),exportType='STEP');return str(p.name)
def assembly(name):return cq.Assembly(name=name)
def generic_chip(name,w,l,h,pads,color=black):
 a=assembly(name);part(a,box(0,0,.08,w,l,max(.15,h-.08)),color,'body')
 # Leads follow actual copper centers, close to body; model-only approximate.
 for i,(x,y,px,py) in enumerate(pads):
  if abs(x)>w/2+.03:
   z=min(h*.55,.36);xe=math.copysign(w/2-.12,x);cx=(x+xe)/2
   part(a,box(cx,y,.02,abs(x-xe)+min(px,.32),min(py,.38),.13),metal,f'lead{i}')
   part(a,box(xe,y,.12,.17,min(py,.38),max(.1,z-.12)),metal,f'ris{i}')
  elif abs(y)>l/2+.03:
   ye=math.copysign(l/2-.12,y);part(a,box(x,(y+ye)/2,.02,min(px,.38),abs(y-ye)+min(py,.32),.13),metal,f'lead{i}')
  else:
   part(a,box(x,y,0,min(px,.4),min(py,.4),.09),metal,f'contact{i}')
 # Pin-one dot only for ICs, not an electrical model.
 part(a,cylinder(-w*.32,l*.32,h,.08 if w<3 else .15,.015),white,'index')
 return a
def chip_passive(name,l,w,h,col):
 a=assembly(name);part(a,box(0,0,.06,l*.72,w,h-.06),col,'body')
 for i,s in enumerate([-1,1]):part(a,box(s*l*.43,0,.02,l*.16,w+.03,h),metal,f'term{i}')
 return a
def socket(name,n):
 a=assembly(name); y=-(n-1)*1.27
 body=box(0,y,0,2.50,n*2.54,8.5)
 holes=[box(0,-i*2.54,5.6,1.05,1.05,3.0) for i in range(n)]
 body=body.cut(*holes);part(a,body,black,'socket')
 for i in range(n):part(a,box(0,-i*2.54,-2.8,.55,.55,2.9),gold,f'pin{i}')
 return a
def idc(name,n):
 a=assembly(name);y=-(n-1)*1.27
 body=box(1.27,y,0,8.9,(n-1)*2.54+9.5,9.0)
 body=body.cut(box(1.27,y,2,6.1,(n-1)*2.54+6.6,7.2))
 # Keyway in side wall.
 body=body.cut(box(1.27-4.45,y,3,2.2,3.4,7))
 part(a,body,black,'housing')
 for i in range(n):
  for j in range(2):part(a,box(j*2.54,-i*2.54,-2.8,.64,.64,9.4),gold,f'p{i}_{j}')
 return a
def usb(name):
 a=assembly(name);shell=box(0,-.03,0,14.5,13.4,6.95)
 shell=shell.cut(box(0,-1.15,.42,12.6,11.8,5.85))
 part(a,shell,metal,'shell')
 part(a,box(0,5.52,.40,12.5,2.0,6.0),black,'rear_insulator')
 part(a,box(0,-.7,1.0,11.5,10.0,1.55),black,'tongue')
 for i,x in enumerate([-3.5,-1,1,3.5]):
  part(a,box(x,-2.25,2.53,.75,4.0,.13),gold,f'pin{i}')
  part(a,box(x,7.05,.08,.75,2.2,.15),gold,f'tail{i}')
 for i,x in enumerate([-6.4,6.4]):part(a,box(x,3.55,-1.90,.6,2.3,2.3),metal,f'stake{i}')
 return a
def jack(name):
 a=assembly(name);body=box(5.2,0,0,14,11.5,6)
 tube=cylinder(-5.3,0,3,3,3.5,(1,0,0)); bore=cylinder(-5.4,0,3,1.8,13.5,(1,0,0))
 part(a,body.cut(bore),black,'housing');part(a,tube.cut(bore),dark,'barrel')
 for i,(x,y) in enumerate([(0,0),(8.3,5),(3.5,-4.5)]):
  part(a,box(x,y,-3,1.0,2.0,3.3),metal,f'term{i}')
 return a
def coinholder(name):
 a=assembly(name)
 part(a,cylinder(0,0,.08,10,3.2),metal,'cr2032_cell')
 part(a,cylinder(0,0,3.28,8.9,.08),cq.Color(.83,.84,.85),'cell_top')
 # Open on negative CAD Y (positive footprint Y); side rails and rear retainer, open front.
 for i,x in enumerate([-10.6,10.6]):
  part(a,box(x,0,0,2.04,5.08,.25),metal,f'pad{i}')
  part(a,box(x*.955,1.0,.2,.3,12.6,3.7),metal,f'wall{i}')
  part(a,box(x*.76,1.0,3.7,5.5,13.1,.25),metal,f'rail{i}')
  part(a,box(x*.53,3.9,3.7,3.8,6.8,.26),metal,f'spring{i}')
 part(a,box(0,7.4,1.0,16.0,.5,3.06),metal,'rear_stop')
 return a
def fuse(name):
 a=assembly(name)
 # Fuse 5x20 along x, centered between 4 clip lands.
 part(a,cylinder(7.0,0,3.0,2.5,9.0,(1,0,0)),white,'fuse_ceramic')
 for i,x in enumerate([4.75,16.0]):part(a,cylinder(x,0,3,2.5,3.0,(1,0,0)),metal,f'fuse_end{i}')
 for i,x in enumerate([3.38,19.73]):
  part(a,box(x,0,0,6.4,5.6,1),metal,f'clip_base{i}')
  for j,y in enumerate([-2.4,2.4]):part(a,box(x,y,.8,4.0,.45,4.6),metal,f'clip{i}_{j}')
 return a
def cap_radial(name,d,pitch,h):
 a=assembly(name);part(a,cylinder(pitch/2,0,.3,d/2,h-.3),dark,'can')
 part(a,cylinder(pitch/2,0,h-.3,d/2-.2,.3),metal,'top')
 for i,x in enumerate([0,pitch]):part(a,cylinder(x,0,-2.5,.27,2.8),metal,f'lead{i}')
 part(a,box(pitch/2+d*.36,0,.4,.35,d*.45,h-.7),white,'negative_mark')
 return a
def terminal(name):
 a=assembly(name);b=box(2.54,0,0,10.16,9.2,8.5)
 for x in [0,5.08]:
  b=b.cut(box(x,-3.3,2.0,3.4,3.0,3.0))
 part(a,b,green,'terminal_housing')
 for i,x in enumerate([0,5.08]):
  part(a,cylinder(x,0,7.8,1.6,.7),metal,f'screw{i}')
  part(a,box(x,0,-3,.9,.9,3.1),metal,f'pin{i}')
 return a
def jst(name):
 a=assembly(name);b=box(3,0,0,10,4.5,6.2).cut(box(3,0,2,8.1,2.8,4.5));part(a,b,white,'housing')
 for i in range(4):part(a,box(i*2,0,-2.5,.5,.5,6.6),gold,f'pin{i}')
 return a
def module(name,tang):
 a=assembly(name);w=26 if tang else 21;length=70 if tang else 51; rows=22.8169 if tang else 17.78
 top=2.54 if tang else 1.37; cy=top-length/2; cx=rows/2; z=10.5
 part(a,box(cx,cy,z,w,length,1.0 if not tang else 1.6),blue if tang else green,'module_pcb')
 boardtop=z+(1.6 if tang else 1.0)
 n=24 if tang else 20
 for side in [0,rows]:
  for i in range(n):
   part(a,box(side,-i*2.54,8.5,.64,.64,3.0),gold,f'header{side}_{i}')
   part(a,cylinder(side,-i*2.54,boardtop,0.78,.06),gold,f'pad{side}_{i}')
 def shell_connector(x,y,w,l,h,code):
  b=box(x,y,boardtop,w,l,h)
  b=b.cut(box(x,y+l/2-.45,boardtop+.35,w-.65,1.0,h-.7))
  part(a,b,metal,code)
 if tang:
  shell_connector(cx,top-3.1,9,7.0,3.2,'usb_c')
  # opposite edge HDMI, hollow opening toward negative CAD y
  y=top-length+5.0; b=box(cx,y,boardtop,15.2,10.5,6.0).cut(box(cx,y-5.0,boardtop+.7,13.5,1.5,4.0));part(a,b,metal,'hdmi')
  part(a,box(cx,cy+4,boardtop,10,10,1.2),black,'fpga')
  part(a,box(cx-2,cy+20,boardtop,5,5,.9),black,'bl702')
  part(a,box(cx,cy-15,boardtop,11,14,1.3),metal,'micro_sd_envelope')
  for i,x in enumerate([cx-8,cx+8]):part(a,box(x,top-9,boardtop,3.5,3.5,2),dark,f'button{i}')
 else:
  shell_connector(cx,top-1.6,7.5,5.8,2.6,'micro_usb')
  part(a,box(cx,cy+3,boardtop,7,7,.9),black,'rp2040')
  part(a,box(cx,top-11,boardtop,4,4,1.8),white,'bootsel')
  part(a,box(cx,top-length+3,boardtop,6,3,3.2),white,'swd_envelope')
 return a
# Data generated from footprint actual pad positions in local coordinates.
data=json.load(open(root/'A10M_Model_Input.json'))
manifest=[]
for item in data:
 name=item['name'];key=item['key'];pads=item['pads'];a=None;cls='Nominal package preview (not vendor model)'
 if key.startswith(('TestPoint','MountingHole')):continue
 if 'USB1046' in key:a=usb(name);cls='Datasheet dimension-based connector envelope'
 elif 'SJ1-3513N' in key:a=jack(name);cls='Datasheet dimension-based jack envelope'
 elif '3034' in key:a=coinholder(name);cls='Datasheet dimension-based approximate retainer with 20x3.2 mm installed cell'
 elif 'RPW0010A' in key:a=generic_chip(name,2,2,1,pads);cls='Nominal TI VQFN package envelope'
 elif 'PinSocket' in key:a=socket(name,24 if '1x24' in key else 20)
 elif 'IDC-Header' in key:a=idc(name,12 if '2x12' in key else 5)
 elif 'PinHeader' in key:
  a=assembly(name);part(a,box(0,-1.27,0,2.54,5.08,2.54),black,'plastic')
  for i in range(2):part(a,box(0,-i*2.54,-2.5,.64,.64,10.6),gold,f'pin{i}')
 elif 'Fuseholder' in key:a=fuse(name)
 elif 'TerminalBlock' in key:a=terminal(name)
 elif 'JST_PH' in key:a=jst(name)
 elif 'CP_Radial_D8' in key:a=cap_radial(name,8,5,12)
 elif 'CP_Radial_D5' in key:a=cap_radial(name,5,2,7)
 elif 'DIP-8' in key:
  a=assembly(name)
  part(a,box(3.81,-3.81,0,9.8,10.1,4.5),black,'socket');part(a,box(3.81,-3.81,4.5,6.4,9.8,3.3),dark,'eeprom')
  for i,(x,y,_,_) in enumerate(pads):part(a,box(x,y,-2.5,.55,.55,7.2),metal,f'lead{i}')
 elif 'C_0603' in key:a=chip_passive(name,1.6,.8,.8,tan)
 elif 'C_0805' in key:a=chip_passive(name,2,1.25,1.0,tan)
 elif 'C_1206' in key:a=chip_passive(name,3.2,1.6,1.35,tan)
 elif 'R_0805' in key:a=chip_passive(name,2,1.25,.55,black)
 elif 'LED_0805' in key:a=chip_passive(name,2,1.25,1.0,cq.Color(.35,.8,.36))
 elif 'Crystal_SMD' in key:
  a=assembly(name);part(a,box(0,0,0,2.5,2,0.3),dark,'base');part(a,box(0,0,.3,2.5,2,.35),metal,'lid')
 elif 'Bourns' in key:
  a=assembly(name);part(a,box(0,0,.1,8,8,4.3),dark,'inductor')
 elif 'QFN-36' in key:a=generic_chip(name,6,6,.9,pads)
 elif 'TSSOP-20' in key:a=generic_chip(name,4.4,6.5,1.2,pads)
 elif 'TSSOP-14' in key:a=generic_chip(name,4.4,5,1.2,pads)
 elif 'TI_DCU' in key:a=generic_chip(name,2.3,2,.9,pads)
 elif 'SOIC-16W' in key:a=generic_chip(name,7.5,10.3,2.65,pads)
 elif 'TI_DRL' in key:a=generic_chip(name,1.2,1.6,.6,pads)
 elif 'TSOT-23' in key:a=generic_chip(name,1.6,2.9,.9,pads)
 elif 'SOT-23' in key:a=generic_chip(name,1.6,2.9,1.1,pads)
 elif 'D_SMB' in key:a=generic_chip(name,4.6,3.6,2.3,pads)
 elif 'D_SMC' in key:a=generic_chip(name,6.8,5.9,2.3,pads)
 elif 'D_SOD' in key:a=generic_chip(name,1.7,1.25,1.0,pads)
 if a is None:raise RuntimeError(key)
 file=save(a,name)
 manifest.append([key,file,cls,item['original']])
for name,tang in [('Tang_Nano_9K_MODULE_ENVELOPE',True),('Raspberry_Pi_Pico_H_MODULE_ENVELOPE',False)]:
 save(module(name,tang),name);manifest.append(['J3' if tang else 'J5',name+'.step','Module assembly envelope; vendor PCB length/width, provisional seating and connectors',''])
with open(root/'A10M_3D_Model_Manifest.csv','w') as f:w=csv.writer(f);w.writerow(['Footprint/reference','Local STEP','Model accuracy classification','Previous KiCad model path']);w.writerows(manifest)
print('Exported',len(manifest),'STEP models')
