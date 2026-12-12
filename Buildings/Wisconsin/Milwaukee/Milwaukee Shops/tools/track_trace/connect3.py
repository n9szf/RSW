import sys, numpy as np, math
from scipy.ndimage import distance_transform_edt
from scipy.spatial import cKDTree
sys.path.insert(0, sys.argv[1]); from fit import *
SPD=sys.argv[1]; RMIN=180.0
T=[np.asarray(t,float) for t in np.load(SPD+"/"+sys.argv[2],allow_pickle=True)]
G=np.load(SPD+"/G.npy"); H,W=G.shape
DT=distance_transform_edt(~(G<165)).astype(np.float32)
def L(t): return np.sum(np.linalg.norm(np.diff(t,axis=0),axis=1))
def curv(t):
    d1=np.gradient(t,axis=0); d2=np.gradient(d1,axis=0)
    return np.abs(d1[:,0]*d2[:,1]-d1[:,1]*d2[:,0])/np.maximum(np.linalg.norm(d1,axis=1)**3,1e-9)
def resample(t,ds=4.0):
    s=np.concatenate([[0],np.cumsum(np.linalg.norm(np.diff(t,axis=0),axis=1))])
    k=np.concatenate([[True],np.diff(s)>1e-6]); t=t[k]; s=s[k]
    n=max(2,int(round(s[-1]/ds))+1); u=np.linspace(0,s[-1],n)
    return np.vstack([np.interp(u,s,t[:,0]),np.interp(u,s,t[:,1])]).T
def hermite(p0,m0,p1,m1,n=80):
    s=np.linspace(0,1,n)[:,None]
    return (2*s**3-3*s**2+1)*p0+(s**3-2*s**2+s)*m0+(-2*s**3+3*s**2)*p1+(s**3-s**2)*m1
def tang(t,i): a=t[max(0,i-3)]; b=t[min(len(t)-1,i+3)]; d=b-a; return d/np.linalg.norm(d)
def railscore(c):
    d=np.gradient(c,axis=0); d/= np.linalg.norm(d,axis=1)[:,None]; n=np.stack([-d[:,1],d[:,0]],1)
    hit=[]
    for s in (-2.35,2.35):
        q=c+n*s; px,py=site2px(q[:,0],q[:,1]); px=np.clip(px.round().astype(int),0,W-1); py=np.clip(py.round().astype(int),0,H-1)
        hit.append(DT[py,px]<=2.5)
    return np.mean(hit[0]&hit[1])
def ends(T):
    out=[]
    for i,t in enumerate(T):
        for e in (0,1):
            a=t if e==1 else t[::-1]
            out.append((i,e,a[-1],tang(a,len(a)-1)))
    return out
from scipy.ndimage import gaussian_filter1d
def smooth(t):
    t=resample(t); n=len(t)
    if n<10: return t
    pad=min(30,n-1); e=np.vstack([t[0]-(t[1:pad+1]-t[0])[::-1],t,t[-1]+(t[-1]-t[-pad-1:-1][::-1])])
    s_=np.vstack([gaussian_filter1d(e[:,0],3),gaussian_filter1d(e[:,1],3)]).T[pad:pad+n]
    return s_
T=[smooth(t) for t in T]
_src=open(SPD+"/bldgclip.py").read().split("obs=[(g.buffer(GAP)")[0]
_ns={"sys":sys,"__name__":"x"}; exec(_src,_ns)
from shapely.geometry import LineString as _LS
from shapely.ops import unary_union as _uu
OBS=_uu([g.buffer(4) for g,a,b,n in _ns["obs"] if a<=1947<=b])
made=0; log=[]
for rnd in range(3):
    T0=[t.copy() for t in T]; allpts=np.vstack(T); owner=np.concatenate([[i]*len(t) for i,t in enumerate(T)]); idxin=np.concatenate([np.arange(len(t)) for t in T])
    tree=cKDTree(allpts)
    # which ends already touch another track (a switch made earlier) -> skip
    E=[]
    for i,e,p,d in ends(T):
        nb=tree.query_ball_point(p,6.0)
        if any(owner[k]!=i for k in nb): continue
        if p[0]>1250 or p[0]<-2580 or p[1]<-2170 or p[1]>560: continue   # site / plan edge
        E.append((i,e,p,d))
    used=set(); new=[]
    for i,e,p,d in E:
        if (i,e) in used: continue
        if (i,1-e) in used and False: pass
        a=T[i] if e==1 else T[i][::-1]
        best=None
        for back in (0,6,12):                       # optionally trim a wandering tail (4 ft points)
            if back>=len(a)-4: break
            Q=a[-1-back]; dQ=tang(a,len(a)-1-back)
            cand=tree.query_ball_point(Q,float(sys.argv[5]))
            for k in cand[::2]:
                j=owner[k]; 
                if j==i: continue
                P=allpts[k]; g=P-Q; dist=np.linalg.norm(g)
                if dist<20 or (g/dist)@dQ<math.cos(math.radians(35)): continue
                tP=tang(T0[j],idxin[k]); 
                if tP@dQ<0: tP=-tP
                if tP@dQ<math.cos(math.radians(40)): continue
                for kk in (0.9,1.2):
                    c=hermite(Q,dQ*dist*kk,P,tP*dist*kk)
                    c=resample(c)
                    if len(c)<5: continue
                    cv=curv(c)[2:-2]
                    if len(cv) and cv.max()>1/RMIN: continue
                    if _LS(c).intersects(OBS): continue
                    sc=railscore(c)
                    # avoid running along some other existing track
                    dd,oo=tree.query(c[2:-int(len(c)*0.35)-1]) if len(c)>8 else (np.array([99.]),None)
                    if np.mean(dd<6)>0.3: continue
                    key=(sc-0.0015*dist)
                    if sc>=float(sys.argv[4]) and (best is None or key>best[0]): best=(key,sc,back,c,j,dist,idxin[k])
        if best:
            key,sc,back,c,j,dist,kj=best
            if kj<12: used.add((j,0))
            if kj>len(T0[j])-13: used.add((j,1))
            a2=np.vstack([a[:len(a)-1-back],c])
            T[i]=a2 if e==1 else a2[::-1]; used.add((i,e)); made+=1
            log.append(f"track {i} end {e} -> track {j}: {dist:.0f} ft, rails on plan {sc:.0%}")
print("connections",made)
print("\n".join(log[:80]))
# final curvature relax and report
out=[]; worst=1e9
for t in T:
    s=resample(t)
    for it in range(200):
        k=curv(s); bad=k>1/RMIN; bad[:2]=bad[-2:]=False
        if not bad.any(): break
        for i in np.nonzero(bad)[0]:
            for j in range(max(1,i-3),min(len(s)-2,i+3)+1): s[j]=0.5*s[j]+0.25*(s[j-1]+s[j+1])
    k=curv(s)[2:-2]; worst=min(worst,1/max(k.max(),1e-9)) if len(k) else worst
    out.append(s)
print("min radius",round(worst))
np.save(SPD+"/"+sys.argv[3],np.array(out,dtype=object),allow_pickle=True)
