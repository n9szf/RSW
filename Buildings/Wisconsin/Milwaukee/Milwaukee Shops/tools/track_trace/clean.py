import sys, json, numpy as np, math
from matplotlib.path import Path
from scipy.interpolate import splprep, splev
SPD=sys.argv[1]
T=[np.asarray(t,float) for t in np.load(SPD+"/tr2.npy",allow_pickle=True)]
feet=[Path(np.array(p)) for p in json.load(open(SPD+"/foot.json"))]
def length(t): return np.sum(np.linalg.norm(np.diff(t,axis=0),axis=1))
def resample(t,ds=4.0):
    s=np.concatenate([[0],np.cumsum(np.linalg.norm(np.diff(t,axis=0),axis=1))])
    keep=np.concatenate([[True],np.diff(s)>1e-6]); t=t[keep]; s=s[keep]
    n=max(2,int(s[-1]/ds)+1); u=np.linspace(0,s[-1],n)
    return np.vstack([np.interp(u,s,t[:,0]),np.interp(u,s,t[:,1])]).T
def turning(t):
    d=np.diff(t,axis=0); a=np.unwrap(np.arctan2(d[:,1],d[:,0])); return np.abs(np.diff(a)).sum()
out=[]; why={}
for i,t in enumerate(T):
    t=resample(t)
    L=length(t)
    if L<60: why[i]="short"; continue
    inside=np.mean([any(f.contains_point(p) for f in feet) for p in t[::3]])
    if inside>0.35: why[i]="inbldg"; continue
    if np.mean((t[:,1]<-2170)&(t[:,0]>-2000)&(t[:,0]<-650))>0.3: why[i]="title"; continue
    tu=math.degrees(turning(resample(t,20)))/max(L,1)*100   # deg per 100 ft
    if tu>45: why[i]=f"wiggle{tu:.0f}"; continue
    out.append(t)
print(len(T),"->",len(out)); 
from collections import Counter; print(Counter(v[:5] for v in why.values()))
np.save(SPD+"/tr3.npy",np.array(out,dtype=object),allow_pickle=True)
