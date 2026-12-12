import sys, numpy as np, math
from scipy.spatial import cKDTree
SPD=sys.argv[1]; RMIN=180.0
T=[np.asarray(t,float) for t in np.load(SPD+"/tr12.npy",allow_pickle=True)]
def mid(t): return t[len(t)//2]
def L(t): return np.sum(np.linalg.norm(np.diff(t,axis=0),axis=1))
# drop junk: transfer pit table rails, employees-building outlines, the lone vertical by the gantry
DROP=[(-1960,-1290,-1205,-1175),(-2150,-1650,80,190),(-1230,-1190,20,200),(-1420,-1380,120,240)]
T=[t for t in T if not any(a<=mid(t)[0]<=b and c<=mid(t)[1]<=d for a,b,c,d in DROP)]
# clip to the site
X0,X1,Y0,Y1=-2600,1300,-2450,600
C=[]
for t in T:
    ins=(t[:,0]>=X0)&(t[:,0]<=X1)&(t[:,1]>=Y0)&(t[:,1]<=Y1)
    i=0
    while i<len(t):
        if ins[i]:
            j=i
            while j+1<len(t) and ins[j+1]: j+=1
            if j-i>=8: C.append(t[i:j+1])
            i=j+1
        else: i+=1
T=[t for t in C if L(t)>=60]
def curv(t):
    d1=np.gradient(t,axis=0); d2=np.gradient(d1,axis=0)
    return np.abs(d1[:,0]*d2[:,1]-d1[:,1]*d2[:,0])/np.maximum(np.linalg.norm(d1,axis=1)**3,1e-9)
def resample(t,ds=4.0):
    s=np.concatenate([[0],np.cumsum(np.linalg.norm(np.diff(t,axis=0),axis=1))])
    k=np.concatenate([[True],np.diff(s)>1e-6]); t=t[k]; s=s[k]
    n=max(2,int(round(s[-1]/ds))+1); u=np.linspace(0,s[-1],n)
    return np.vstack([np.interp(u,s,t[:,0]),np.interp(u,s,t[:,1])]).T
def tang(t,i): a=t[max(0,i-3)]; b=t[min(len(t)-1,i+3)]; d=b-a; return d/np.linalg.norm(d)
def hermite(p0,m0,p1,m1,n=80):
    s=np.linspace(0,1,n)[:,None]
    return (2*s**3-3*s**2+1)*p0+(s**3-2*s**2+s)*m0+(-2*s**3+3*s**2)*p1+(s**3-s**2)*m1
fixed=trimmed=0; still=[]
for rnd in range(5):
    T0=[t.copy() for t in T]
    allp=np.vstack(T0); own=np.concatenate([[i]*len(t) for i,t in enumerate(T0)]); idx=np.concatenate([np.arange(len(t)) for t in T0]); tree=cKDTree(allp)
    for i in range(len(T)):
        for e in (0,1):
            a=T[i] if e==1 else T[i][::-1]; p=a[-1]; d=tang(a,len(a)-1)
            nb=[k for k in tree.query_ball_point(p,12) if own[k]!=i]
            if not nb: continue
            k=min(nb,key=lambda k:np.linalg.norm(allp[k]-p)); B=T0[own[k]]; j=idx[k]; tb=tang(B,j)
            if tb@d<0: tb=-tb
            ang=math.degrees(math.acos(min(1,tb@d)))
            if ang<=6: continue
            if ang>60: continue          # a crossing or a track ending at a pit/building: leave
            sgn=1 if (B[min(len(B)-1,j+1)]-B[max(0,j-1)])@tb>0 else -1
            done=False
            for back in (10,20,30,45,60,80):
                if back>=len(a)-3: break
                for ahead in (8,15,25,40,60):
                    kk=j+sgn*ahead
                    if not (0<=kk<len(B)): continue
                    Q=a[-1-back]; mQ=tang(a,len(a)-1-back); P=B[kk]; ch=np.linalg.norm(P-Q)
                    for m in (0.8,1.0,1.3):
                        H=resample(hermite(Q,mQ*ch*m,P,tb*ch*m))
                        if len(H)>4 and curv(H)[2:-2].max()<1/RMIN:
                            a2=np.vstack([a[:-1-back],H]); done=True; break
                    if done: break
                if done: break
            if done: fixed+=1
            else:
                # cannot blend at 180 ft: stop the track 20 ft short of the other one (a stub, no kink)
                dd=np.linalg.norm(a-p,axis=1); cut=np.nonzero(dd>20)[0]
                a2=a[:cut[-1]+1] if len(cut) else a; trimmed+=1
            T[i]=a2 if e==1 else a2[::-1]
print("switches blended",fixed,"trimmed to stubs",trimmed)
# final check
allp=np.vstack(T); own=np.concatenate([[i]*len(t) for i,t in enumerate(T)]); idx=np.concatenate([np.arange(len(t)) for t in T]); tree=cKDTree(allp)
bad=0
for i,t in enumerate(T):
    for e in (0,1):
        a=t if e==1 else t[::-1]; p=a[-1]; d=tang(a,len(a)-1)
        nb=[k for k in tree.query_ball_point(p,12) if own[k]!=i]
        if nb:
            k=min(nb,key=lambda k:np.linalg.norm(allp[k]-p)); tb=tang(T[own[k]],idx[k])
            a_=math.degrees(math.acos(min(1,abs(tb@d))))
            if 6<a_<=60: bad+=1
out=[];worst=1e9
for t in T:
    s=resample(t)
    for it in range(200):
        k=curv(s); b=k>1/RMIN; b[:2]=b[-2:]=False
        if not b.any(): break
        for q in np.nonzero(b)[0]:
            for j in range(max(1,q-3),min(len(s)-2,q+3)+1): s[j]=0.5*s[j]+0.25*(s[j-1]+s[j+1])
    k=curv(s)[2:-2]
    if len(k): worst=min(worst,1/max(k.max(),1e-9))
    out.append(s)
print("tracks",len(out),"ends still meeting at an angle",bad,"min radius",round(worst))
np.save(SPD+"/tr13.npy",np.array(out,dtype=object),allow_pickle=True)
