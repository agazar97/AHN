import json,pathlib,matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle,Circle,Patch
from matplotlib.collections import LineCollection
from matplotlib.lines import Line2D
root=pathlib.Path(__file__).resolve().parent.parent
d=json.load(open(root/'A10_Preview_Geometry.json')); v=json.load(open(root/'A10_Validation.json'))
fig=plt.figure(figsize=(16.5,12),dpi=185,facecolor='#f4f6f7')
fig.text(.045,.961,'AHN-8   /   REV A.0.10',fontsize=27,weight='bold',color='#142e39')
fig.text(.046,.929,'Power routing • 160 × 100 mm • two-layer carrier • engineering draft',fontsize=14,color='#445d64')
main=fig.add_axes([.045,.305,.91,.60]); a=fig.add_axes([.05,.057,.43,.20]); c=fig.add_axes([.53,.057,.42,.20])
def draw(ax,bounds,labels=False):
 xmin,xmax,ymin,ymax=bounds;ax.set_xlim(xmin,xmax);ax.set_ylim(ymax,ymin);ax.set_aspect('equal');ax.set_facecolor('#183c36')
 ax.tick_params(left=False,bottom=False,labelleft=False,labelbottom=False)
 for s in ax.spines.values():s.set_color('#183c36')
 ax.add_patch(Rectangle((0,0),160,100,facecolor='#183c36',edgecolor='#102b27',lw=1.6,zorder=0))
 for r in d['reservations']:
  x,y,z,t=r['rectangle_mm'];ax.add_patch(Rectangle((x,y),z-x,t-y,facecolor='#28534a',edgecolor='#6b9a91',lw=.8,linestyle='--',zorder=1))
  if labels and 'module' in r['name']:ax.text((x+z)/2,(y+t)/2,r['name'],fontsize=9,color='#b5dbce',ha='center',va='center',zorder=1,rotation=90 if z-x<t-y else 0)
 for f in d['footprints']:
  x,y,z,t=f['courtyard'];ax.add_patch(Rectangle((x,y),z-x,t-y,fill=False,edgecolor='#8ba69a',lw=.32,alpha=.72,zorder=2))
 scale=min(ax.bbox.width/(xmax-xmin),ax.bbox.height/(ymax-ymin))*72/fig.dpi
 for layer,color,zorder in [('B.Cu','#6ea7e8',3),('F.Cu','#f9ab54',4)]:
  tr=[t for t in d['tracks'] if t['layer']==layer]
  ax.add_collection(LineCollection([[t['a'],t['z']] for t in tr],linewidths=[max(.4,t['width']*scale) for t in tr],colors=color,alpha=.91,capstyle='round',joinstyle='round',zorder=zorder))
 for f in d['footprints']:
  for p in f['pads']:
   x,y,z,t=p['bbox'];color='#101e23' if p['npth'] else '#e6d494'
   if p['npth'] or p['tht']:ax.add_patch(Circle(p['position'],min(t-y,z-x)/2,facecolor=color,edgecolor='#304943',lw=.25,zorder=5))
   else:ax.add_patch(Rectangle((x,y),z-x,t-y,facecolor=color,edgecolor='#354742',lw=.15,zorder=5))
  if not labels or f['ref'] in ('J1','F1','U1','U2','U3','U4','J3','J4','J5','J6','J8','J9','J10','J11','U12','J13','J14','D3','L1','U16','U17'):
   x,y=f['position'];ax.text(x,y-.8,f['ref'],fontsize=6.3 if labels else 6.8,color='white',ha='center',va='bottom',zorder=8,weight='medium',clip_on=True,bbox=dict(facecolor='#193d37',edgecolor='none',pad=.3,alpha=.7))
 for via in d['vias']:
  ax.add_patch(Circle(via['position'],via['diameter']/2,facecolor='#e0d1a0',edgecolor='#172c32',lw=.35,zorder=6))
  ax.add_patch(Circle(via['position'],via['drill']/2,facecolor='#192a30',edgecolor='none',zorder=7))
draw(main,(-1,161,-1,101),True);draw(a,(4,47,3,38));draw(c,(112,160,6,47))
fig.text(.05,.268,'INPUT PROTECTION AND BUCK REGULATOR',weight='bold',fontsize=11,color='#19343e')
fig.text(.53,.268,'USB POWER DISTRIBUTION — PORTS 1 & 2',weight='bold',fontsize=11,color='#19343e')
fig.legend(handles=[Line2D([0],[0],color='#e78b32',lw=4,label='Top copper'),Line2D([0],[0],color='#5999d6',lw=4,label='Bottom copper'),Patch(facecolor='#e6d494',edgecolor='#304943',label='Pads / vias')],loc='center',bbox_to_anchor=(.50,.292),ncol=3,frameon=False,fontsize=10)
fig.text(.05,.025,f"{v['track_segments']:,} trace segments  •  {v['vias']} vias  •  {v['core_power_nets_closed']} core power nets connected  •  {v['unconnected_items']} unrouted items remain",fontsize=11,color='#263f48')
fig.text(.95,.025,'NOT FOR FABRICATION',fontsize=10,color='#a13a2d',weight='bold',ha='right')
for ext in ('png','svg'):fig.savefig(root/'preview'/f'A10_Power_Routing_Overview.{ext}',facecolor=fig.get_facecolor())
