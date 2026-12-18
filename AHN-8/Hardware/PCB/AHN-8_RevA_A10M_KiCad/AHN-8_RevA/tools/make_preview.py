import json,csv,pathlib,matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle,Circle,Ellipse
from matplotlib.transforms import Affine2D
import matplotlib.patheffects as pe
here=pathlib.Path(__file__).parent
root=here/'AHN-8_RevA' if (here/'AHN-8_RevA').is_dir() else here.parent
geo=json.loads((root/'A09_Placement_Geometry.json').read_text())
data=json.loads((root/'A09_Preview_Geometry.json').read_text())
rows={r['Ref']:r for r in csv.DictReader(open(root/'A09_Placement.csv'))}
colors={'Power architecture':'#F5BA61','Tang Nano 9K':'#A6D7FF','RP2040 and four-port hub':'#65D1DB','PCM5102A DAC':'#F8A8D9','DS3231 and 24LC256':'#A5DC8B','Expansion header':'#BAA8EF','Front panel':'#E3D0A0','Mechanical':'#D9E1E3'}
fig=plt.figure(figsize=(16.8,11.8),facecolor='#f6f7f5',dpi=180)
ax=fig.add_axes([.055,.16,.89,.73]); ax.set_aspect('equal')
ax.set_xlim(-4,164);ax.set_ylim(104,-4);ax.axis('off')
ax.add_patch(Rectangle((0,0),160,100,facecolor='#174738',edgecolor='#102b24',lw=1.6))
# Module body/access rectangles: exact provisional CAD reservation geometry.
for res in geo['reservations']:
 x,y,xx,yy=res['rectangle_mm']
 ax.add_patch(Rectangle((x,y),xx-x,yy-y,facecolor='#3f5e54' if 'module' in res['name'] else '#204d40',edgecolor='#A7D3BF',lw=1.15,linestyle=(0,(4,3)),alpha=.92))
# Exact footprint positions and pad centers/sizes projected into the coordinate system.
for g in data:
 r=g['ref']; x,y,xx,yy=g['box'];group=rows[r]['Sheet or function'];c=colors[group]
 if not r.startswith('H'):
  ax.add_patch(Rectangle((x,y),xx-x,yy-y,linewidth=.48,edgecolor=c,facecolor=c,alpha=.27))
 for pd in g['pads']:
  px,py,w,h=pd['x'],pd['y'],pd['w'],pd['h'];a=pd['ang']
  if pd['npth']:
   ax.add_patch(Circle((px,py),pd['drill_x']/2,facecolor='#f6f7f5',edgecolor='#0e241d',lw=.8));continue
  # Pad glyphs illustrate size and center. Native KiCad plot is the exact authoritative copper shape.
  transform=Affine2D().rotate_deg_around(px,py,-a)+ax.transData
  if abs(w-h)<.00001 and pd['shape']=='0':obj=Ellipse((px,py),w,h,facecolor='#E8BF73',edgecolor='#503C24',lw=.20,transform=transform)
  else:obj=Rectangle((px-w/2,py-h/2),w,h,facecolor='#E8BF73',edgecolor='#503C24',lw=.20,transform=transform)
  ax.add_patch(obj)
  if pd['drill_x']>0:
   ax.add_patch(Ellipse((px,py),pd['drill_x'],pd['drill_y'],facecolor='#153D30',edgecolor='#e8bf73',lw=.15,transform=transform))
# Large anchors and module labels. These are placed as overlay labels, not added to board copper.
def note(t,x,y,size=9,col='#f4f9f5',rotation=0,box=False):
 ax.text(x,y,t,ha='center',va='center',fontsize=size,color=col,fontweight='semibold',rotation=rotation,
         bbox=dict(boxstyle='round,pad=.26',fc='#174738',ec='none',alpha=.92) if box else None,
         path_effects=[pe.withStroke(linewidth=2.3,foreground='#174738')])
note('TANG NANO 9K',62.4,44,13,rotation=90)
note('PICO H',99.9,29,13,rotation=90)
note('USB-C DEBUG',62.4,5,8)
note('HDMI ACCESS',62.4,92.5,8)
for r,label in [('F1','F1  FUSE'),('J1','DC INPUT'),('J13','EXPANSION'),('J14','FRONT PANEL'),('U4','U4 HUB'),('U12','U12 DAC'),('U16','U16 RTC'),('U17','U17 EEPROM'),('BT1','CR2032')]:
 x,y,xx,yy=next(g['box'] for g in data if g['ref']==r)
 if r in ['J13','J14']:
  note(label,(x+xx)/2,(y+yy)/2,7.2,rotation=90,box=True)
 elif r=='U4':note(label,125,40,7,box=True)
 elif r=='U12':note(label,99,73,7,box=True)
 elif r=='F1':note(label,(x+xx)/2,(y+yy)/2,7)
 else:note(label,(x+xx)/2,(y+yy)/2,7,box=True)
for i,y in enumerate([17,39,61,83],1):note(f'USB {i}',153,y,9,box=True)
note('LINE OUT',96,93,7.5,box=True)
# Dimensions around the board, top and left.
ax.annotate('',xy=(0,-1.7),xytext=(160,-1.7),arrowprops=dict(arrowstyle='<->',color='#334a41',lw=.9))
ax.text(80,-1.8,'160 mm',ha='center',va='bottom',fontsize=10,color='#243a32',fontweight='semibold',bbox=dict(fc='#f6f7f5',ec='none',pad=1.5))
ax.annotate('',xy=(-1.8,0),xytext=(-1.8,100),arrowprops=dict(arrowstyle='<->',color='#334a41',lw=.9))
ax.text(-1.9,50,'100 mm',ha='center',va='center',rotation=90,fontsize=10,color='#243a32',fontweight='semibold',bbox=dict(fc='#f6f7f5',ec='none',pad=1.5))
fig.text(.055,.949,'AHN-8 | Rev A.0.9',fontsize=27,weight='bold',color='#163b30',va='top')
fig.text(.055,.908,'Preliminary motherboard placement · Top view',fontsize=15,color='#425c52',va='top')
fig.text(.945,.944,'PLACEMENT ONLY',fontsize=12,weight='bold',color='#946017',ha='right',va='top')
fig.text(.945,.916,'2 layers · 160 × 100 mm · 1.6 mm',fontsize=11,color='#425c52',ha='right',va='top')
leg=[('Power','#F5BA61'),('Module sockets','#A6D7FF'),('USB / RP2040','#65D1DB'),('Audio','#F8A8D9'),('RTC / EEPROM','#A5DC8B'),('Expansion','#BAA8EF'),('Front panel','#E3D0A0')]
for j,(name,c) in enumerate(leg):
 x=.057+(j%4)*.23;y=.125-(j//4)*.032
 fig.add_artist(Rectangle((x,y),.019,.013,transform=fig.transFigure,facecolor=c,edgecolor='#476652',lw=.45))
 fig.text(x+.024,y+.0065,name,fontsize=10,va='center',color='#263f36')
fig.text(.057,.045,'Actual footprint coordinates and provisional module reservations. Pad glyphs are illustrative; native KiCad board is authoritative.',fontsize=10,color='#4f625b')
fig.text(.945,.045,'NOT ROUTED / NOT FOR FABRICATION',fontsize=10,color='#946017',fontweight='semibold',ha='right')
fig.savefig(root/'preview/A09_Placement_Overview.png',dpi=180)
fig.savefig(root/'preview/A09_Placement_Overview.svg')
