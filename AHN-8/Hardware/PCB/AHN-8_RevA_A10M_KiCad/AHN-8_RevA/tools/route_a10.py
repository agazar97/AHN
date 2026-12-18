#!/usr/bin/python3
import pcbnew as p, numpy as np, ctypes as ct, math, collections, pathlib, json, csv, sys
root=pathlib.Path(__file__).resolve().parent.parent
b=p.LoadBoard(str(root/'AHN-8_RevA.kicad_pcb'))
if list(b.GetTracks()):raise RuntimeError('Run on clean A09-derived board only; final A10 is already routed.')
lib=ct.CDLL('/tmp/ahn8grid.so'); lib.route.argtypes=[ct.c_int,ct.c_int,ct.c_void_p,ct.c_void_p,*([ct.c_int]*6),ct.c_void_p,ct.c_int];lib.route.restype=ct.c_int
mm=p.ToMM
def pos(v):return (mm(v.x)-35,mm(v.y)-35)
def vec(q):return p.VECTOR2I(p.FromMM(q[0]+35),p.FromMM(q[1]+35))
def bb(a):
 z=a.GetBoundingBox();return (mm(z.GetLeft())-35,mm(z.GetTop())-35,mm(z.GetRight())-35,mm(z.GetBottom())-35)
# Refine local placement: swap equal-size C6/C63 sites to shorten buck power loop.
fps={f.GetReference():f for f in b.GetFootprints()}
fps['C6'].SetPosition(vec((25.3,33.5)));fps['C6'].SetOrientationDegrees(0)
fps['C63'].SetPosition(vec((20.5,29.5)));fps['C63'].SetOrientationDegrees(90)
fps['C4'].SetPosition(vec((36,23.5)));fps['C4'].Reference().SetVisible(False);fps['C63'].Reference().SetVisible(False)
nets={n.GetNetname():n for n in b.GetNetsByNetcode().values()}
P={};objs=[];routes=[];fails=[]
for f in b.GetFootprints():
 for pad in f.Pads():
  layers=(int(pad.IsOnLayer(p.F_Cu))|2*int(pad.IsOnLayer(p.B_Cu)))
  if pad.GetAttribute()==p.PAD_ATTRIB_NPTH:layers=3
  if not layers:continue
  name=pad.GetNetname(); x,y=pos(pad.GetPosition()); ob=(name,layers,'box',bb(pad),'pad',pad.GetAttribute()==p.PAD_ATTRIB_SMD)
  objs.append(ob)
  if pad.GetNumber():P.setdefault(f.GetReference()+'.'+pad.GetNumber(),[]).append((name,(x,y),layers))
def item(ref):
 # fuse duplicate lands explicit index
 if '@' in ref:a,i=ref.split('@');return P[a][int(i)]
 return P[ref][0]
def seg(net,a,z,w,l):
 if math.dist(a,z)<1e-5:return
 t=p.PCB_TRACK(b);t.SetStart(vec(a));t.SetEnd(vec(z));t.SetWidth(p.FromMM(w));t.SetLayer([p.F_Cu,p.B_Cu][l]);t.SetNet(nets[net]);b.Add(t)
 objs.append((net,1<<l,'seg',(*a,*z,w/2),'track',False))
def via(net,q):
 if any(o[0]==net and o[4]=='via' and math.dist(q,o[3][:2])<.001 for o in objs):return
 v=p.PCB_VIA(b);v.SetPosition(vec(q));v.SetWidth(p.FromMM(.75));v.SetDrill(p.FromMM(.35));v.SetViaType(p.VIATYPE_THROUGH);v.SetLayerPair(p.F_Cu,p.B_Cu);v.SetNet(nets[net]);b.Add(v)
 objs.append((net,3,'seg',(*q,*q,.375),'via',False))
def route(a,z,widths,tag='',prefer=0):
 A=item(a) if isinstance(a,str) else a; Z=item(z) if isinstance(z,str) else z
 net,ap,al=A;zn,zp,zl=Z
 assert net==zn,(a,z,A,Z)
 # Avoid .45 mm tracks at 0.65-mm-pitch audio IC leads.
 if any(isinstance(k,str) and k.startswith(('U12.','U13.','U18.','U19.')) for k in (a,z)):widths=[w for w in widths if w<=.30] or [.3,.2,.18]
 for wi in widths:
  # Fine grid when needed; wider paths use 0.2 mm.
  step=.05 if wi<=.2 else (.1 if wi<=.25 else .2)
  for margin in [5,13,28]:
   x0=max(0,math.floor((min(ap[0],zp[0])-margin)/step)*step);y0=max(0,math.floor((min(ap[1],zp[1])-margin)/step)*step)
   x1=min(160,math.ceil((max(ap[0],zp[0])+margin)/step)*step);y1=min(100,math.ceil((max(ap[1],zp[1])+margin)/step)*step)
   W=int(round((x1-x0)/step))+1;H=int(round((y1-y0)/step))+1
   obs=np.zeros((2,H,W),dtype=np.uint8);vm=np.zeros((H,W),dtype=np.uint8)
   def paint(arr,shape,c,extra):
    if shape=='box':xlo,ylo,xhi,yhi=c; r=0
    else:
     ax,ay,bx,by,r=c;xlo=min(ax,bx);xhi=max(ax,bx);ylo=min(ay,by);yhi=max(ay,by)
    d=extra+r
    ix=max(0,int(math.ceil((xlo-d-x0)/step-1e-7))); jx=min(W-1,int(math.floor((xhi+d-x0)/step+1e-7)))
    iy=max(0,int(math.ceil((ylo-d-y0)/step-1e-7))); jy=min(H-1,int(math.floor((yhi+d-y0)/step+1e-7)))
    if ix>jx or iy>jy:return
    if shape=='box':arr[iy:jy+1,ix:jx+1]=1;return
    X=x0+step*np.arange(ix,jx+1)[None,:];Y=y0+step*np.arange(iy,jy+1)[:,None]
    vx=bx-ax;vy=by-ay;vv=vx*vx+vy*vy
    t=np.clip(((X-ax)*vx+(Y-ay)*vy)/vv,0,1) if vv else 0
    arr[iy:jy+1,ix:jx+1]|=((X-ax-t*vx)**2+(Y-ay-t*vy)**2<=d*d)
   # narrow tracks may escape 0.5 mm pitch with 0.25 clearance only; slight margin.
   extra=.25+wi/2+.006
   for on,ls,sh,c,kind,smd in objs:
    same=on==net and bool(net)
    if not same:
     for l in range(2):
      if ls&(1<<l):paint(obs[l],sh,c,extra)
     paint(vm,sh,c,.375+.25+.03)
    elif kind=='pad': paint(vm,sh,c,.375+.16)
    elif kind=='via':paint(vm,sh,c,.375+.10)
   xx=x0+np.arange(W)*step; yy=y0+np.arange(H)*step
   for ar in obs:
    ar[:,(xx<.5+wi/2)|(xx>159.5-wi/2)]=1;ar[(yy<.5+wi/2)|(yy>99.5-wi/2),:]=1
   vm[:,(xx<.9)|(xx>159.1)]=1;vm[(yy<.9)|(yy>99.1),:]=1
   # snapped points: select nearby grid centers free on legal layers; exact end stub checked by DRC.
   def snap(q,ls):
    ix=round((q[0]-x0)/step);iy=round((q[1]-y0)/step);opts=[]
    for i in range(max(0,ix-2),min(W,ix+3)):
     for j in range(max(0,iy-2),min(H,iy+3)):
      avail=sum((1<<l) for l in range(2) if ls&(1<<l) and not obs[l,j,i])
      # Avoid moving more than half a grid unless no close grid node.
      dist=math.dist(q,(x0+i*step,y0+j*step))
      if avail and dist<=max(.13,step*.8):opts.append((dist,i,j,avail))
    return min(opts)[1:] if opts else None
   sa=snap(ap,al);sz=snap(zp,zl)
   if not sa or not sz: continue
   out=np.empty(2*W*H,np.int32)
   count=lib.route(W,H,obs.ctypes.data,vm.ctypes.data,*sa,*sz,out.ctypes.data,out.size)
   if count<=0:continue
   def decode(i):
    l=int(i)//(W*H);j=int(i)%(W*H);return (round(x0+(j%W)*step,5),round(y0+(j//W)*step,5)),l
   path=[decode(i) for i in out[:count]]
   # collapse collinear segments
   nodes=[path[0]]
   for i in range(1,len(path)-1):
    a0,l0=path[i-1];a1,l1=path[i];a2,l2=path[i+1]
    if l0==l1==l2 and abs((a1[0]-a0[0])*(a2[1]-a1[1])-(a1[1]-a0[1])*(a2[0]-a1[0]))<1e-8:continue
    nodes.append(path[i])
   if len(path)>1:nodes.append(path[-1])
   seg(net,ap,nodes[0][0],wi,nodes[0][1]);seg(net,nodes[-1][0],zp,wi,nodes[-1][1])
   length=math.dist(ap,nodes[0][0])+math.dist(zp,nodes[-1][0]);nv=0
   for (q,l),(r,ll) in zip(nodes,nodes[1:]):
    if l==ll:seg(net,q,r,wi,l);length+=math.dist(q,r)
    else:via(net,q);nv+=1
   routes.append([tag,str(a),str(z),net,wi,round(length,3),nv]);print('OK',tag,a,z,wi,round(length,1),nv,flush=True)
   return True
 fails.append([tag,str(a),str(z),net,str(widths)]);print('FAIL',tag,a,z,flush=True);return False
def manual(net,pts,width,layer=0,tag=''):
 for a,z in zip(pts,pts[1:]):seg(net,a,z,width,layer)
 routes.append([tag,str(pts[0]),str(pts[-1]),net,width,round(sum(math.dist(a,z) for a,z in zip(pts,pts[1:])),3),0])
# Pre-reserve all fine-pitch reference and digital supply escapes before routing.
nano='/NANO_3V3_REF';pico='/RP2040 and four-port hub/PICO_3V3_REF'
for k in ('U5.3','U5.6','U5.7','U6.3','U6.6','U6.7'):
 name,q,l=item(k);center=pos(fps[k.split('.')[0]].GetPosition());sg=1 if q[0]>center[0] else -1
 end=(q[0]+sg*.95,q[1]);manual(name,[q,end],.18,tag='fine-pitch supply escape')
 P[k+'-escape']=[(name,end,1)]
# Main fuse and eFuse escapes. A .18-mm escape is provisional: must be widened/thermally reviewed before order.
raw='/Power architecture/VIN_RAW';fused='/Power architecture/VIN_FUSED';sys5='/+5V_SYS';dig='/+3V3_DIG';aud='/+3V3_AUDIO'
route('F1.1@0','F1.1@1',[2.5,2], 'fuse clip')
route('J1.1','F1.1@1',[2.5,2,1.5], 'DC input')
route('F1.2@0','F1.2@1',[2.5,2], 'fuse clip')
# Escape center lands along opposite ends (avoids interleaved peripheral pads).
manual(fused,[(34.75,19),(34.75,17.35)],.18,tag='eFuse IN neck')
manual(sys5,[(35.25,19),(35.25,20.65)],.18,tag='eFuse OUT neck')
# Route from escape endpoints. First fanout horizontally with a narrow neck, later widening.
manual(fused,[(34.75,17.35),(33.7,17.35)],.25,tag='eFuse IN escape')
manual(fused,[(33.7,17.35),(33.7,16.5)],.6,tag='eFuse IN via landing')
via(fused,(33.7,17.35));via(fused,(33.7,16.5))
manual(fused,[(33.7,17.35),(33.7,16.5)],.65,1,tag='eFuse IN parallel vias')
route((fused,(33.7,17.35),2),'F1.2@1',[1.5,1.0,.65],'eFuse IN broad copper')
manual(sys5,[(35.25,20.65),(35.25,20.8),(36.4,20.8)],.3,tag='eFuse OUT escape')
route((sys5,(36.4,20.8),1),'C3.1',[1.0,.8,.5,.3],'eFuse OUT broad copper')
route('F1.2@0','J2.1',[2,1.5,1.0],'input switch feed')
route('F1.2@0','D1.1',[1.5,1,.6],'TVS clamp')
route('F1.2@1','C1.1',[.8,.6,.35],'eFuse input bypass')
route('F1.2@1','R3.1',[.35,.25,.18],'UVLO divider input')
route('C3.1','C2.1',[1.5,1.0,.6,.35],'bulk 5V')
route('C2.1','JP1.1',[1.5,1,.65],'Tang jumper supply')
route('JP1.2','TP6.1',[1.0,.65,.4],'Tang power tap')
route('JP1.2','J4.22',[1.2,1,.8,.55],'Tang module supply')
route('C3.1','C6.1',[1.5,1,.7,.4],'buck feed')
route('C6.1','U2.3',[.7,.45,.3,.2],'buck input bypass')
route('C6.2','U2.4',[.65,.45,.25],'buck short input return')
route('U2.3','U2.2',[.35,.25,.18],'buck enable')
route('U2.5','L1.1',[.65,.45,.3,.2],'buck switching loop')
route('U2.5','C7.2',[.35,.25,.18],'buck bootstrap SW')
route('U2.6','C7.1',[.3,.25,.18],'buck bootstrap BST')
route('L1.2','C8.1',[1.1,.8,.55],'buck output')
route('C8.1','C9.1',[1.1,.8,.5],'buck output bypass')
route('U2.1','C8.1',[.35,.25,.18],'buck feedback')
route('C8.1','TP4.1',[.5,.35,.25],'digital rail test')
# USB power local switches, local port load caps, connector VBUS.
for i in range(4):
 u=f'U{8+i}';j=f'J{8+i}';ci=f'C{28+3*i}';bulk=f'C{29+3*i}';co=f'C{30+3*i}'
 route(ci+'.1',u+'.5',[.65,.45,.3,.2],f'USB{i+1} switch input cap')
 route(u+'.1',co+'.1',[.65,.45,.3,.2],f'USB{i+1} switch output cap')
 route(co+'.1',bulk+'.1',[.8,.6,.4,.25],f'USB{i+1} VBUS bulk')
 route(bulk+'.1',j+'.1',[.8,.6,.4],f'USB{i+1} VBUS connector')
# Primary 5V distribution via cap landing nodes. Main width target 2.0; never silently fall back.
route('C2.1','D3.2',[2.0,1.5,1.0],'5V main east')
route('D3.2','C28.1',[2.0,1.5,1.0,.65],'USB power trunk head')
for i in range(3):route(f'C{28+3*i}.1',f'C{31+3*i}.1',[2.0,1.5,1.0,.65],'USB power trunk')
route('D3.1','J6.2',[1.0,.75,.5],'Pico VSYS')
route('D3.1','TP7.1',[.65,.4,.25],'Pico VSYS test')
# Audio LDO supply and local load branches
route('C3.1','C10.1',[1.0,.75,.5],'audio supply branch')
route('C10.1','U3.1',[.55,.35,.2],'audio LDO input')
route('U3.1','U3.3',[.35,.25,.18],'audio LDO enable')
route('C11.1','U3.5',[.55,.35,.2],'audio LDO output')
route('C11.1','TP5.1',[.5,.35,.2],'audio rail test')
# Expansion switches
route('C6.1','C62.1',[.8,.55,.35],'expansion 5V feed')
route('C62.1','U20.1',[.55,.35,.2],'expansion 5V switch in')
route('U20.1','U20.3',[.35,.25,.18],'expansion 5V enable')
route('L1.2','C64.1',[.8,.55,.35],'expansion 3V3 feed')
route('C64.1','U21.1',[.55,.35,.2],'expansion 3V3 switch in')
route('U21.1','U21.3',[.35,.25,.18],'expansion 3V3 enable')
route('U6.6-escape','C26.1',[.18],'Pico reference U6 right')
# Route hub-supply decoupler network before short pin escapes so the hub is not
# fed through a daisy-chain of 0.18-mm power traces.
route('C8.1','C23.1',[.85,.65,.45],'digital east feed')
for a,z in [('C23.1','C17.1'),('C17.1','C18.1'),('C17.1','C16.1'),('C16.1','C15.1'),('C15.1','C14.1'),('C14.1','C19.1'),('C16.1','C20.1'),('C16.1','C27.1')]:
 route(a,z,[.65,.45,.25,.18],'hub decoupler feed')
for a,z in [('C14.1','U4.5'),('C15.1','U4.10'),('C16.1','U4.15'),('C17.1','U4.23'),('C18.1','U4.29'),('C19.1','U4.36')]:
 route(a,z,[.25,.18],'hub local supply lead')
route('U6.7-escape','C27.1',[.18],'U6 supply')
# Connect remaining small branches via local nearest-neighbour tree. Keep scope explicit.
for n,anchors,ww in [(sys5,['C2.1','C3.1','C6.1','C28.1','C31.1','C34.1','C37.1','C10.1','C62.1','JP1.1','D3.2'],[.5,.35,.25,.18]),(dig,['C8.1','C9.1','L1.2','C64.1'],[.55,.35,.25,.18]),(aud,['C11.1','U3.5','TP5.1'],[.45,.3,.2,.18])]:
 # Only pads not already present as end of a successful path; avoid treating failed branches as connected.
 connected=set(str(r[k]) for r in routes if r[3]==n for k in (1,2))
 remain=[key for key,v in P.items() if v[0][0]==n and key not in connected and key not in ('U1.6','U6.7','U6.7-escape') and len(v)==1]
 pool=[key for key in P if key in connected and P[key][0][0]==n]
 while remain and pool:
  dist,k,h=min((math.dist(item(k)[1],item(h)[1]),k,h) for k in remain for h in pool)
  remain.remove(k)
  if route(h,k,ww,'rail local branch'):pool.append(k)
# Module reference rails; never tie these to the main buck rail.
for n,anchor in [('/NANO_3V3_REF','J3.24'),('/RP2040 and four-port hub/PICO_3V3_REF','J6.5')]:
 pool=[anchor];remain=[key for key,v in P.items() if v[0][0]==n and key!=anchor and len(v)==1 and not (key.startswith(('U5.','U6.')) and not key.endswith('-escape'))]
 while remain:
  _,k,h=min((math.dist(item(k)[1],item(h)[1]),k,h) for k in remain for h in pool);remain.remove(k)
  if route(h,k,([.18] if k.endswith('-escape') or h.endswith('-escape') else [.45,.3,.2,.18]),'module reference supply'):pool.append(k)
# Expansion output rails (each has local cap, port pin, optional TP).
for n in ['/Expansion header/EXP_5V','/Expansion header/EXP_3V3']:
 keys=[k for k,v in P.items() if v[0][0]==n and len(v)==1]
 if not keys:continue
 pool=[next((k for k in keys if k.startswith('U')),keys[0])];remaining=[k for k in keys if k not in pool]
 while remaining:
  _,k,h=min((math.dist(item(k)[1],item(h)[1]),k,h) for k in remaining for h in pool);remaining.remove(k)
  if route(h,k,[.65,.45,.25,.18],'protected expansion output'):pool.append(k)
# Local GND return links only near regulators; global GND pours intentionally deferred.
for a,z,w in [('C8.2','C9.2',[.75,.5,.3]),('C10.2','U3.2',[.45,.3,.2]),('C11.2','U3.2',[.45,.3,.2])]:
 route(a,z,w,'local return')
# Power-controller setting nets: land at perimeter of the side pads to avoid
# the central high-current pads. No special track-clearance rule.
for pin in [1,2,3,4,7,8,9,10]:
 pkey='U1.'+str(pin);name,q,l=min(P[pkey],key=lambda t:abs(abs(t[1][0]-35)-.9))
 P[pkey+'-edge']=[(name,(33.8 if pin<5 else 36.2,q[1]),1)]
for a,z,w in [('R1.1','J2.2',[.35,.25]),('R1.2','R2.1',[.25,.18]),('R1.2','U1.1-edge',[.18]),('R3.2','R4.1',[.25,.18]),('R4.1','U1.2-edge',[.18]),('R5.2','R6.1',[.25,.18]),('R5.2','U1.4-edge',[.18]),('R7.2','U1.3-edge',[.18]),('R7.2','TP2.1',[.25,.18]),('U1.7-edge','C4.1',[.18]),('U1.9-edge','R8.1',[.18]),('U1.10-edge','C5.1',[.18]),('R9.2','D2.2',[.3,.25,.18]),('U1.8-edge','C3.2',[.18])]:
 route(a,z,w,'power controller local')
p.SaveBoard(str(root/'AHN-8_RevA.kicad_pcb'),b)
with open(root/'A10_Routing_Log.csv','w') as f:
 w=csv.writer(f);w.writerow(['Group','From','To','Net','Width mm','Length mm','Vias']);w.writerows(routes)
with open(root/'A10_Unrouted_Attempts.csv','w') as f:
 w=csv.writer(f);w.writerow(['Group','From','To','Net','Widths attempted']);w.writerows(fails)
print('SUCCESS',len(routes),'FAIL',len(fails),flush=True)
