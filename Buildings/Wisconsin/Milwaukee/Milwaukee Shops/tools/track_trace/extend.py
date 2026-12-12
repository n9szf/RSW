import sys, json, numpy as np, math
sys.path.insert(0, sys.argv[1]); from fit import *
SPD=sys.argv[1]
G=np.load(SPD+"/G.npy"); D=(G<165); H,W=D.shape
def runs_along(p,n,span=14):
    ts=np.arange(-span,span+1)
    xs=np.round(p[0]+n[0]*ts).astype(int); ys=np.round(p[1]+n[1]*ts).astype(int)
    ok=(xs>=0)&(xs<W)&(ys>=0)&(ys<H); v=np.zeros(len(ts),bool); v[ok]=D[ys[ok],xs[ok]]
    out=[];i=0
    while i<len(ts):
        if v[i]:
            j=i
            while j+1<len(ts) and v[j+1]: j+=1
            out.append(((ts[i]+ts[j])/2, j-i+1)); i=j+1
        else: i+=1
    return out
def pair_mid(p,n,span=14,want=None):
    r=[c for c,w in runs_along(p,n,span) if w<=4]
    best=None
    for i in range(len(r)):
        for j in range(i+1,len(r)):
            s=r[j]-r[i]
            if 6<=s<=10.5:
                m=(r[i]+r[j])/2; sc=abs(m-(0 if want is None else want))+0.5*abs(s-8)
                if best is None or sc<best[0]: best=(sc,m)
    return None if best is None else best[1]
def follow(p,d,step=6,maxgap=36,maxlen=30000):
    pts=[p.copy()]; gap=0; tot=0
    while tot<maxlen:
        q=p+d*(step+gap); n=np.array([-d[1],d[0]])
        m=pair_mid(q,n,span=9)
        if m is None or abs(m)>4:
            gap+=step
            if gap>maxgap: break
            continue
        q=q+n*m; nd=q-p; nd/=np.linalg.norm(nd)
        if abs(math.degrees(math.atan2(d[0]*nd[1]-d[1]*nd[0],d@nd)))>6: 
            gap+=step
            if gap>maxgap: break
            continue
        d=0.7*d+0.3*nd; d/=np.linalg.norm(d)
        p=q; pts.append(p.copy()); tot+=step+gap; gap=0
    return np.array(pts)

from scipy.spatial import cKDTree
def resample(t,ds=4.0):
    s_=np.concatenate([[0],np.cumsum(np.linalg.norm(np.diff(t,axis=0),axis=1))])
    k=np.concatenate([[True],np.diff(s_)>1e-6]); t=t[k]; s_=s_[k]
    n=max(2,int(round(s_[-1]/ds))+1); u=np.linspace(0,s_[-1],n)
    return np.vstack([np.interp(u,s_,t[:,0]),np.interp(u,s_,t[:,1])]).T
T=[np.asarray(t,float) for t in np.load(SPD+"/tr8.npy",allow_pickle=True)]
allp=np.vstack(T); own=np.concatenate([[i]*len(t) for i,t in enumerate(T)]); tree=cKDTree(allp)
ext=0
for i in range(len(T)):
    for e in (0,1):
        a=T[i] if e==1 else T[i][::-1]
        p=a[-1]
        if any(own[k]!=i for k in tree.query_ball_point(p,6)): continue
        d=a[-1]-a[-4]; d/=np.linalg.norm(d)
        # to pixel space
        px,py=site2px([p[0],p[0]+d[0]*10],[p[1],p[1]+d[1]*10]); P=np.array([px[0],py[0]]); Dp=np.array([px[1]-px[0],py[1]-py[0]]); Dp/=np.linalg.norm(Dp)
        f=follow(P,Dp,maxgap=70)
        if len(f)<6: continue
        S=np.array(px2site(f[:,0],f[:,1])).T
        # stop where it meets another track
        dd,kk=tree.query(S)
        stop=len(S)
        for j in range(3,len(S)):
            if dd[j]<4 and own[kk[j]]!=i: stop=j+1; break
        S=S[1:stop]
        if len(S)<4: continue
        a2=resample(np.vstack([a,S])); T[i]=a2 if e==1 else a2[::-1]; ext+=1
print("extended ends",ext)
np.save(SPD+"/tr8b.npy",np.array(T,dtype=object),allow_pickle=True)
