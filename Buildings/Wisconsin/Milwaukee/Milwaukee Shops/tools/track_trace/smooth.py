import sys, json, numpy as np, math
from scipy.ndimage import gaussian_filter1d
from scipy.spatial import cKDTree
SPD=sys.argv[1]
RMIN=float(sys.argv[2]) if len(sys.argv)>2 else 180.0
T=[np.asarray(t,float) for t in np.load(SPD+"/tr3.npy",allow_pickle=True)]
EXCL=[(-900,-640,-1010,-870),(-2200,-1640,90,180)]
def inex(p): return any(x0<=p[0]<=x1 and y0<=p[1]<=y1 for x0,x1,y0,y1 in EXCL)
T=[t for t in T if np.mean([inex(p) for p in t])<0.4 and np.mean(t[:,1]<-2180)<0.5]
T=[t[t[:,1]>=-2180] for t in T]; T=[t for t in T if len(t)>10]
def L(t): return np.sum(np.linalg.norm(np.diff(t,axis=0),axis=1))
def resample(t,ds=4.0):
    s=np.concatenate([[0],np.cumsum(np.linalg.norm(np.diff(t,axis=0),axis=1))])
    k=np.concatenate([[True],np.diff(s)>1e-6]); t=t[k]; s=s[k]
    n=max(2,int(round(s[-1]/ds))+1); u=np.linspace(0,s[-1],n)
    return np.vstack([np.interp(u,s,t[:,0]),np.interp(u,s,t[:,1])]).T
def curv(t):
    d1=np.gradient(t,axis=0); d2=np.gradient(d1,axis=0)
    return np.abs(d1[:,0]*d2[:,1]-d1[:,1]*d2[:,0])/np.maximum(np.linalg.norm(d1,axis=1)**3,1e-9)
def smooth(t,sig=6,pin_ends=False):
    t=resample(t)
    if len(t)<8: return t
    n=len(t); pad=min(40,n-1)
    a=t[0]-(t[1:pad+1]-t[0])[::-1]; b=t[-1]+(t[-1]-t[-pad-1:-1][::-1])   # point-reflect ends: keeps end tangent
    e=np.vstack([a,t,b])
    s=np.vstack([gaussian_filter1d(e[:,0],sig),gaussian_filter1d(e[:,1],sig)]).T[pad:pad+n]
    for it in range(60):
        k=curv(s)
        bad=k>1/RMIN
        if not bad[3:-3].any(): break
        w=gaussian_filter1d(bad.astype(float),4)>0.05
        e=np.vstack([s[0]-(s[1:pad+1]-s[0])[::-1],s,s[-1]+(s[-1]-s[-pad-1:-1][::-1])])
        sm=np.vstack([gaussian_filter1d(e[:,0],4),gaussian_filter1d(e[:,1],4)]).T[pad:pad+n]
        s[w]=sm[w]
    if pin_ends: s[0]=t[0]; s[-1]=t[-1]
    return s
T=[smooth(t) for t in T]
# ---- remove duplicates / trim overlaps (longest first)
T.sort(key=L,reverse=True)
keep=[]
for t in T:
    if keep:
        tree=cKDTree(np.vstack(keep)); d,_=tree.query(t)
        on=d<3.0
        if on.mean()>0.7: continue
        # keep longest run not on existing track (+ 1 point overlap)
        best=None;i=0
        while i<len(t):
            if not on[i]:
                j=i
                while j+1<len(t) and not on[j+1]: j+=1
                if best is None or j-i>best[1]-best[0]: best=(i,j)
                i=j+1
            else: i+=1
        if best is None: continue
        i,j=best; t=t[max(0,i-2):j+3]
    if L(t)>=50: keep.append(t)
T=keep
print("after dedupe",len(T))
# ---- join pieces end to end (same track broken by a gap)
def enddir(t,end):
    a,b=(t[0],t[min(6,len(t)-1)]) if end==0 else (t[-1],t[max(-7,-len(t))])
    d=a-b; return a, d/np.linalg.norm(d)
changed=True
while changed:
    changed=False
    for i in range(len(T)):
        for ei in (0,1):
            pi,di=enddir(T[i],ei)
            for j in range(len(T)):
                if j==i: continue
                for ej in (0,1):
                    pj,dj=enddir(T[j],ej)
                    g=pj-pi; dist=np.linalg.norm(g)
                    if 0<dist<45 and di@(-dj)>math.cos(math.radians(8)) and (g/dist)@di>math.cos(math.radians(10)):
                        a=T[i] if ei==1 else T[i][::-1]; b=T[j] if ej==0 else T[j][::-1]
                        T[i]=smooth(np.vstack([a,b])); del T[j]; changed=True; break
                if changed: break
            if changed: break
        if changed: break
print("after join",len(T))
np.save(SPD+"/tr4.npy",np.array(T,dtype=object),allow_pickle=True)
