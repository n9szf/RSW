import sys, numpy as np
from scipy.ndimage import gaussian_filter1d
SPD=sys.argv[1]; RMIN=180.0
T=[np.asarray(t,float) for t in np.load(SPD+"/tr5.npy",allow_pickle=True)]
def resample(t,ds=4.0):
    s=np.concatenate([[0],np.cumsum(np.linalg.norm(np.diff(t,axis=0),axis=1))])
    k=np.concatenate([[True],np.diff(s)>1e-6]); t=t[k]; s=s[k]
    n=max(2,int(round(s[-1]/ds))+1); u=np.linspace(0,s[-1],n)
    return np.vstack([np.interp(u,s,t[:,0]),np.interp(u,s,t[:,1])]).T
def curv(t):
    d1=np.gradient(t,axis=0); d2=np.gradient(d1,axis=0)
    return np.abs(d1[:,0]*d2[:,1]-d1[:,1]*d2[:,0])/np.maximum(np.linalg.norm(d1,axis=1)**3,1e-9)
out=[]; worst=[]
for t in T:
    s=resample(t); n=len(s)
    for it in range(200):
        k=curv(s); bad=k>1/RMIN; bad[:2]=bad[-2:]=False
        if not bad.any(): break
        idx=np.nonzero(bad)[0]
        for i in idx:                      # local Laplacian relax, ends fixed
            lo,hi=max(1,i-3),min(n-2,i+3)
            for j in range(lo,hi+1): s[j]=0.5*s[j]+0.25*(s[j-1]+s[j+1])
    k=curv(s)[2:-2]; worst.append(1/max(k.max(),1e-9) if len(k) else 1e9)
    out.append(s)
w=np.array(worst); print("tracks",len(out),"min radius over all",w.min().round(), "count<170",(w<170).sum())
np.save(SPD+"/tr6.npy",np.array(out,dtype=object),allow_pickle=True)
# turn-angle check between consecutive 4-ft chords (hard bend test)
mx=0
for s in out:
    d=np.diff(s,axis=0); a=np.degrees(np.abs(np.angle(np.exp(1j*np.diff(np.arctan2(d[:,1],d[:,0]))))))
    if len(a): mx=max(mx,a.max())
print("largest angle between 4 ft chords: %.2f deg (R180 = %.2f)"%(mx,np.degrees(4/180)))
print("total track ft", sum(np.sum(np.linalg.norm(np.diff(s,axis=0),axis=1)) for s in out))
