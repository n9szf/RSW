import sys, numpy as np, math
from scipy.interpolate import splprep, splev
SPD=sys.argv[1]; RMIN=180.0
T=[np.asarray(t,float) for t in np.load(SPD+"/tr6.npy",allow_pickle=True)]
def L(t): return np.sum(np.linalg.norm(np.diff(t,axis=0),axis=1))
def curv(t):
    d1=np.gradient(t,axis=0); d2=np.gradient(d1,axis=0)
    return np.abs(d1[:,0]*d2[:,1]-d1[:,1]*d2[:,0])/np.maximum(np.linalg.norm(d1,axis=1)**3,1e-9)
def resample(t,ds=4.0):
    s=np.concatenate([[0],np.cumsum(np.linalg.norm(np.diff(t,axis=0),axis=1))])
    k=np.concatenate([[True],np.diff(s)>1e-6]); t=t[k]; s=s[k]
    n=max(2,int(round(s[-1]/ds))+1); u=np.linspace(0,s[-1],n)
    return np.vstack([np.interp(u,s,t[:,0]),np.interp(u,s,t[:,1])]).T
T=[t for t in T if L(t)>=90]
def mid(t): return t[len(t)//2]
DROP=[(-1420,-1380,120,240),(-2150,-1650,80,110)]
T=[t for t in T if not any(a<=mid(t)[0]<=b and c<=mid(t)[1]<=d for a,b,c,d in DROP)]
T=[t for t in T if not (L(t)<250 and mid(t)[1]>280 and mid(t)[0]<-600)]
from scipy.spatial import cKDTree
T.sort(key=L,reverse=True); keep=[]
for t in T:
    if keep:
        d,_=cKDTree(np.vstack(keep)).query(t)
        if np.mean(d<10.5)>0.4 or (d<10.5).sum()*4>150: continue
    keep.append(t)
print("parallel-duplicate filter",len(T),"->",len(keep)); T=keep
# extend tracks that leave the plan's east edge heading east: straight on to the site edge
ext=0
for i,t in enumerate(T):
    for end in (0,1):
        a=t if end==1 else t[::-1]
        d=a[-1]-a[-6]; d/=np.linalg.norm(d)
        if a[-1][0]>60 and a[-1][1]>90 and d[0]>math.cos(math.radians(5)):
            n=int((1300-a[-1][0])/d[0]/4)
            if n>0: a=np.vstack([a,a[-1]+np.outer(np.arange(1,n+1)*4,d)]); ext+=1
        T[i]=a if end==1 else a[::-1]; t=T[i]
print("extended east",ext)
# Davies / Lapham fan east of 35th St (rev 6 estimate, now as smooth splines, R checked)
fan=[]
for k in range(8):
    P=np.array([[80+k*12,190],[430+k*22,-300],[460+k*30,-620],[380+k*50,-1100],[440+k*55,-1500]],float)
    tck,u=splprep(P.T,s=0,k=3); s=np.array(splev(np.linspace(0,1,800),tck)).T; s=resample(s)
    for it in range(300):
        c=curv(s); bad=c>1/RMIN; bad[:2]=bad[-2:]=False
        if not bad.any(): break
        for i in np.nonzero(bad)[0]:
            for j in range(max(1,i-4),min(len(s)-2,i+4)+1): s[j]=0.5*s[j]+0.25*(s[j-1]+s[j+1])
    fan.append(s)
rmin=min(1/curv(s)[2:-2].max() for s in T+fan)
print("tracks",len(T),"fan",len(fan),"min R",round(rmin))
np.save(SPD+"/tr7.npy",np.array(T,dtype=object),allow_pickle=True)
def fmt(t): return "["+",".join(f"[{x:.1f},{y:.1f}]" for x,y in t)+"]"
with open("/mnt/user-data/outputs/shops/track_data.scad","w") as f:
    f.write("""// =====================================================================
//  Rib Side Works - Milwaukee Road Shops - TRACK DATA (generated, rev 9 track)
//  Centre lines in the site (DNR) frame, feet, a point every 4 ft.
//  TRACKS_1944: traced from the Battey & Childs plot plan of 14 Oct 1944, which draws
//    both rails of every track. The rail pairs were followed automatically, then each
//    centre line was smoothed so no curve is sharper than 180 ft radius (about 32 deg)
//    and every diverging track leaves its parent tangentially (no kinks). Fit to the DNR
//    frame about 20 ft. Tracks that run off the plan's east edge are carried straight on.
//  TRACKS_EAST: the Davies / Lapham yard fan east of 35th St (ESTIMATE, not on the plan),
//    smooth splines with the same 180 ft limit.
// =====================================================================
""")
    f.write("TRACKS_1944 = [\n"+",\n".join(fmt(t) for t in T)+"];\n")
    f.write("TRACKS_EAST = [\n"+",\n".join(fmt(t) for t in fan)+"];\n")
import os; print(os.path.getsize("/mnt/user-data/outputs/shops/track_data.scad")//1024,"KB")
