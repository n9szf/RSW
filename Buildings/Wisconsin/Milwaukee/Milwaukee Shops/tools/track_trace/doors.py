# Rev 9e: tracks that meet a shop wall end-on run in through a door.
import sys, re, json, math, numpy as np
from shapely.geometry import Polygon, LineString, Point
from shapely.ops import substring, nearest_points
SPD=sys.argv[1]; R="/mnt/user-data/outputs/shops"; P=R+"/track_data.scad"
src=open(SPD+"/bldgclip.py").read().split("obs=[(g.buffer(GAP)")[0]
ns={"sys":sys}; sys.argv=[sys.argv[0],SPD]; exec(src,ns)
shops=[(g,a,b,n) for g,a,b,n in ns["obs"] if n not in ("LD-3","RH1","RH1 pit","RH2","RH2 remnant","RH2 pit","transfer pit") and not n.endswith("tower") and b>=1944 and g.area>1500]
T=[np.asarray(t,float) for t in np.load(SPD+"/tr13.npy",allow_pickle=True)]
T=[t for t in T if not (-1850<=t[len(t)//2][0]<=-1500 and 75<=t[len(t)//2][1]<=135)]
FAN=[np.asarray(f,float) for f in np.load(SPD+"/fan.npy",allow_pickle=True)]
txt=open(P).read()
def parse(name):
    blk=txt[txt.index(name+" = ["):]; blk=blk[:blk.index("];")]
    out=[]
    for m in re.finditer(r"^\[(\d+),(\d+),\[(.*)\]\]",blk,re.M):
        out.append([int(m.group(1)),int(m.group(2)),np.array([[float(x),float(y)] for x,y in re.findall(r"\[(-?[\d.]+),(-?[\d.]+)\]",m.group(3))])])
    return out
def edge_normal(poly,pt):
    c=np.array(poly.exterior.coords); best=None
    for i in range(len(c)-1):
        a,b=c[i],c[i+1]; ab=b-a; L=np.linalg.norm(ab)
        if L<1e-6: continue
        t=np.clip((np.array(pt)-a)@ab/L**2,0,1); d=np.linalg.norm(a+ab*t-pt)
        if best is None or d<best[0]: best=(d,np.array([-ab[1],ab[0]])/L)
    return best[1]
doors=[]; inside=[]; ext=0
def process(lines, pieces):
    global ext
    for t in lines:
        ln=LineString(t)
        for g,a,b,n in shops:
            if not ln.intersects(g.boundary): continue
            X=ln.intersection(g.boundary)
            pts=[X] if X.geom_type=="Point" else [q for q in getattr(X,"geoms",[]) if q.geom_type=="Point"]
            for c in pts:
                s=ln.project(c); s0,s1=max(0,s-3),min(ln.length,s+3)
                p0=np.array(ln.interpolate(s0).coords[0]); p1=np.array(ln.interpolate(s1).coords[0]); d=(p1-p0)/np.linalg.norm(p1-p0)
                nrm=edge_normal(g,np.array(c.coords[0]))
                if abs(d@nrm)<math.cos(math.radians(25)): continue          # glancing: not a door
                sgn=1 if g.contains(ln.interpolate(min(ln.length,s+4))) else -1
                head=d*sgn
                # outside piece whose end is near this crossing -> run it to the wall (+2 ft into the door)
                hit=False
                for pc in pieces:
                    y0,y1,q=pc
                    for e in (0,-1):
                        if np.linalg.norm(q[e]-np.array(c.coords[0]))<14 and ln.distance(Point(q[e]))<0.6:
                            se=ln.project(Point(q[e])); sd=s+2*sgn
                            seg=substring(ln,min(se,sd),max(se,sd)); sp=np.array(seg.coords)
                            if np.linalg.norm(sp[0]-q[e])>np.linalg.norm(sp[-1]-q[e]): sp=sp[::-1]
                            pc[2]=np.vstack([sp[::-1],q[1:]]) if e==0 else np.vstack([q[:-1],sp])
                            ya,yb=max(y0,a),min(y1,b)
                            if ya<=yb:
                                doors.append([ya,yb,round(c.x,1),round(c.y,1),round(math.degrees(math.atan2(head[1],head[0])),1)])
                                # inside run, rails in the floor, to 10 ft short of the far wall (max 400 ft)
                                inn=ln.intersection(g)
                                segs=[inn] if inn.geom_type=="LineString" else list(getattr(inn,"geoms",[]))
                                for sg in segs:
                                    if sg.distance(c)<0.5 and sg.length>25:
                                        a_=ln.project(Point(sg.coords[0])); b_=ln.project(Point(sg.coords[-1])); lo,hi=min(a_,b_),max(a_,b_)
                                        lo2,hi2=(lo+2, min(hi-10, lo+400)) if sgn>0 else (max(lo+10, hi-400), hi-2)
                                        if hi2-lo2>15: inside.append([ya,yb,np.array(substring(ln,lo2,hi2).coords)])
                                ext+=1; hit=True
                            break
                    if hit: break
pieces=parse("TRACKS_1944"); east=parse("TRACKS_EAST")
process(T,pieces); process(FAN,east)
# second pass: free ends that stop short of a shop wall and point at it (the plan stopped drawing the
# track at the building line): carry them straight on to the wall, into a door.
from scipy.spatial import cKDTree
def free_end_pass(pieces):
    global ext
    allp=np.vstack([q for _,_,q in pieces]); own=np.concatenate([[i]*len(q) for i,(_,_,q) in enumerate(pieces)]); tree=cKDTree(allp)
    for i,pc in enumerate(pieces):
        y0,y1,q=pc
        for e in (0,-1):
            p_=q[e]; o=q[min(6,len(q)-1)] if e==0 else q[max(-7,-len(q))]
            if any(own[k]!=i for k in tree.query_ball_point(p_,7)): continue
            d=(p_-o)/np.linalg.norm(p_-o)
            ray=LineString([p_, p_+d*45])
            best=None
            for g,a,b,n in shops:
                if max(y0,a)>min(y1,b) or not ray.intersects(g): continue
                X=ray.intersection(g.boundary)
                cands=[X] if X.geom_type=="Point" else [qq for qq in getattr(X,"geoms",[]) if qq.geom_type=="Point"]
                for c in cands:
                    dist=np.linalg.norm(np.array(c.coords[0])-p_)
                    nrm=edge_normal(g,np.array(c.coords[0]))
                    if abs(d@nrm)<math.cos(math.radians(25)): continue
                    if best is None or dist<best[0]: best=(dist,c,g,a,b)
            if best is None: continue
            dist,c,g,a,b=best; cp=np.array(c.coords[0]); end=cp+d*2
            n_=max(2,int(dist/4)+1); add=np.array([p_+(end-p_)*k/n_ for k in range(1,n_+1)])
            pc[2]=np.vstack([add[::-1],q]) if e==0 else np.vstack([q,add])
            ya,yb=max(y0,a),min(y1,b)
            doors.append([ya,yb,round(cp[0],1),round(cp[1],1),round(math.degrees(math.atan2(d[1],d[0])),1)])
            # inside run straight on to 10 ft short of the far wall (max 300 ft)
            far=LineString([cp+d*2, cp+d*400]).intersection(g)
            segs=[far] if far.geom_type=="LineString" else list(getattr(far,"geoms",[]))
            segs=[sg for sg in segs if sg.length>0 and Point(sg.coords[0]).distance(Point(cp+d*2))<1]
            if segs and segs[0].length>25:
                L_=min(segs[0].length-10,300); n2=max(2,int(L_/4)+1)
                inside.append([ya,yb,np.array([cp+d*2+d*L_*k/(n2-1) for k in range(n2)])])
            ext+=1
free_end_pass(pieces); free_end_pass(east)
# dedupe doors and inside runs
D={}; 
for d in doors: D[(round(d[2]),round(d[3]))]=d
doors=list(D.values())
I={}
for y0,y1,q in inside: I[(round(q[0][0]),round(q[0][1]),round(q[-1][0]),round(q[-1][1]))]=[y0,y1,q]
inside=list(I.values())
print("tracks run into a door",ext,"doors",len(doors),"inside runs",len(inside))
def _rs(t,ds=4.0):
    t=np.asarray(t,float); s_=np.concatenate([[0],np.cumsum(np.linalg.norm(np.diff(t,axis=0),axis=1))])
    k=np.concatenate([[True],np.diff(s_)>1e-3]); t=t[k]; s_=s_[k]
    n=max(2,int(round(s_[-1]/ds))+1); u=np.linspace(0,s_[-1],n)
    return np.vstack([np.interp(u,s_,t[:,0]),np.interp(u,s_,t[:,1])]).T
def fmt(s): s=_rs(s); return "["+",".join(f"[{x:.1f},{y:.1f}]" for x,y in s)+"]"
def lst(name,L): return f"{name} = [\n"+",\n".join(f"[{a},{min(b,2999)},{fmt(s)}]" for a,b,s in L)+"];\n"
hdr=txt[:txt.index("TRACKS_1944 = [")]
if "Rev 9e" not in hdr:
    hdr=hdr.replace("//  TRACKS_EAST:","//  Rev 9e: a track that meets a shop wall end-on (within 25 deg of square) now runs to the wall\n//    through a door (TRACK_DOORS: [first, last, x, y, heading into the building]); TRACKS_INSIDE\n//    carries it on across the shop floor, rails set in the floor, drawn when INTERIOR = true.\n//  TRACKS_EAST:")
out=hdr+lst("TRACKS_1944",pieces)+lst("TRACKS_EAST",east)+lst("TRACKS_INSIDE",inside)
out+="// [first_year, last_year, x, y, heading deg into the building]\nTRACK_DOORS = [\n"+",\n".join(f"[{d[0]},{min(d[1],2999)},{d[2]},{d[3]},{d[4]}]" for d in doors)+"];\n"
open(P,"w").write(out)
