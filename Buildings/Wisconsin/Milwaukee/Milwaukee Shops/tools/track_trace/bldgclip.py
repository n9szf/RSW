import sys, re, json, math, numpy as np
from shapely.geometry import Polygon, LineString, Point, MultiLineString
from shapely.ops import unary_union
import shapely
SPD=sys.argv[1]; R="/mnt/user-data/outputs/shops"
GAP=5.0
obs=[]   # (shapely geom, first_year, last_year, name)
fs=json.load(open("/tmp/d/files.json"))
for fname,mod in fs:
    t=open(R+"/buildings/"+fname).read()
    m=re.search(r"use <\.\./(.*?)>", t)
    if m: t=open(R+"/"+m.group(1)).read()
    er=re.search(r"era >= (\d+) && era <= (\d+)", t); a,b=(int(er.group(1)),int(er.group(2))) if er else (0,3000)
    for pm in re.finditer(r"poly_building\((\[\[.*?\]\])", t):
        obs.append((Polygon(json.loads(pm.group(1))).buffer(0),a,b,fname))
    for rm in re.finditer(r"rect_building\((-?[\d.]+), (-?[\d.]+), (-?[\d.]+), (-?[\d.]+)", t):
        x,y,L,W=map(float,rm.groups()); obs.append((Polygon([[x,y-W/2],[x+L,y-W/2],[x+L,y+W/2],[x,y+W/2]]),a,b,fname))
    for hm in re.finditer(r"hip_tower\((-?[\d.]+), (-?[\d.]+), (-?[\d.]+), (-?[\d.]+)", t):
        x,y,L,W=map(float,hm.groups()); obs.append((Polygon([[x,y-W/2],[x+L,y-W/2],[x+L,y+W/2],[x,y+W/2]]),a,b,fname+" tower"))
# Diesel House LD-3 (1950): DNR outline
LD3=[[78,-443],[99,-466],[128,-404],[193,-360],[215,-395],[324,-317],[408,-425],[183,-595],[156,-561],[110,-593],[78,-545]]
obs.append((Polygon(LD3),1950,1985,"LD-3"))
def ring(cx,cy,ri,ro,a0,a1,n=90):
    A=np.radians(np.linspace(a0,a1,n))
    pts=[(cx+ro*math.cos(t),cy+ro*math.sin(t)) for t in A]+[(cx+ri*math.cos(t),cy+ri*math.sin(t)) for t in A[::-1]]
    return Polygon(pts).buffer(0)
# roundhouse stall rings (opening left free) and turntable pits
obs.append((ring(-693,-197,95,193,26.5,26.5+46*7.5),1880,1985,"RH1"))
obs.append((Point(-693,-197).buffer(57,64),1880,1985,"RH1 pit"))
obs.append((ring(-60,-357,88,175,45,45+40*360/44),1880,1949,"RH2"))
obs.append((ring(-60,-357,88,188,45+28*360/44,45+39*360/44),1950,1985,"RH2 remnant"))
obs.append((Point(-60,-357).buffer(49.5,64),1880,1985,"RH2 pit"))
# transfer pits
for cx,cy,L,W,a in ((-1619,-1150,638,85,1913),(-710,-520,563,58,1880)):
    obs.append((Polygon([[cx-L/2,cy-W/2],[cx+L/2,cy-W/2],[cx+L/2,cy+W/2],[cx-L/2,cy+W/2]]),a,1985,"transfer pit"))
obs=[(g.buffer(GAP),a,b,n) for g,a,b,n in obs if b>=1944]
print("obstacles",len(obs))
T=[np.asarray(t,float) for t in np.load(SPD+"/tr13.npy",allow_pickle=True)]
T=[t for t in T if not (-1850<=t[len(t)//2][0]<=-1500 and 75<=t[len(t)//2][1]<=135)]
_old=open(R+"/track_data.scad").read(); _e=_old[_old.index("TRACKS_EAST = ["):]
import os
if os.path.exists(SPD+"/fan.npy"): FAN=[np.asarray(f,float) for f in np.load(SPD+"/fan.npy",allow_pickle=True)]
else:
    FAN=[]
    for line in _e.split("\n")[1:]:
        if line.strip().startswith("[["):
            FAN.append(np.array([[float(a),float(b)] for a,b in re.findall(r"\[(-?[\d.]+),(-?[\d.]+)\]",line)]))
    np.save(SPD+"/fan.npy",np.array(FAN,dtype=object),allow_pickle=True)
print("fan tracks",len(FAN))
# era breakpoints: the track is the 1944 layout; a building that exists in 1944 removes the track inside it
# for every era; a later building removes it from its first year on.
def clip(T):
  out=[]
  def pieces(line, geom):
      d=line.difference(geom)
      if d.is_empty: return []
      return [np.array(g.coords) for g in (d.geoms if hasattr(d,"geoms") else [d]) if g.length>=30]
  cut_always=unary_union([g for g,a,b,n in obs if a<=1944])
  later=sorted({a for g,a,b,n in obs if a>1944})
  stats={}
  for t in T:
      ln=LineString(t)
      base=pieces(ln, cut_always)
      # split eras at each later building's first year
      edges=[0]+later+[3000]
      for k in range(len(edges)-1):
          y0,y1=edges[k],edges[k+1]-1
          g=unary_union([gg for gg,a,b,n in obs if a>1944 and a<=y0 and b>=y0]) if y0>1944 else None
          for p in base:
              segs=[p] if g is None or g.is_empty else pieces(LineString(p),g)
              for s in segs: out.append((y0,y1,s))
  # merge identical pieces across consecutive eras
  merged={}
  for y0,y1,s in out:
      key=(round(s[0][0],1),round(s[0][1],1),round(s[-1][0],1),round(s[-1][1],1),len(s))
      if key in merged: merged[key][0]=min(merged[key][0],y0); merged[key][1]=max(merged[key][1],y1)
      else: merged[key]=[y0,y1,s]
  res=list(merged.values())

  return list(merged.values())
res=clip(T); resE=clip(FAN)
L0=sum(LineString(t).length for t in T); L1=sum(LineString(s).length for a,b,s in res if a<=1947<=b)
print("pieces",len(res),"track ft 1944 plan",round(L0),"in 1947 after clipping",round(L1))
# report hits
hits={}
for t in T:
    ln=LineString(t)
    for g,a,b,n in obs:
        if a<=1947<=b and ln.intersects(g): hits[n]=hits.get(n,0)+1
print(sorted(hits.items(),key=lambda x:-x[1])[:25])
def _rs(t,ds=4.0):
    t=np.asarray(t,float); s_=np.concatenate([[0],np.cumsum(np.linalg.norm(np.diff(t,axis=0),axis=1))])
    k=np.concatenate([[True],np.diff(s_)>1e-3]); t=t[k]; s_=s_[k]
    n=max(2,int(round(s_[-1]/ds))+1); u=np.linspace(0,s_[-1],n)
    return np.vstack([np.interp(u,s_,t[:,0]),np.interp(u,s_,t[:,1])]).T
def fmt(s): s=_rs(s); return "["+",".join(f"[{x:.1f},{y:.1f}]" for x,y in s)+"]"
P=R+"/track_data.scad"; old=open(P).read()
hdr=old[:old.index("TRACKS_1944 = [")]; east="TRACKS_EAST = [\n"+",\n".join(f"[{a},{min(b,2999)},{fmt(s_)}]" for a,b,s_ in resE)+"];\n"
hdr=hdr if "Rev 9c" in hdr else hdr.replace("//  TRACKS_EAST:","//  Rev 9c: track stops 5 ft short of building walls, roundhouse stall rings, turntable and\n//    transfer pits (no track runs into the side of a building). Each piece carries the years it\n//    is drawn: [first_year, last_year, points]. A building built after 1944 (LD-3 1950, LD-34 1951,\n//    CD-76 1946 ...) cuts the track only from its first year.\n//  TRACKS_EAST:")
open(P,"w").write(hdr+"TRACKS_1944 = [\n"+",\n".join(f"[{a},{min(b,2999)},{fmt(s)}]" for a,b,s in res)+"];\n"+east)
