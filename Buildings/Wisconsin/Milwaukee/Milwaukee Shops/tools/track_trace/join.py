import sys, numpy as np, math
from scipy.spatial import cKDTree
SPD=sys.argv[1]; RMIN=180.0
T=[np.asarray(t,float) for t in np.load(SPD+"/tr4.npy",allow_pickle=True)]
def curv(t):
    d1=np.gradient(t,axis=0); d2=np.gradient(d1,axis=0)
    return np.abs(d1[:,0]*d2[:,1]-d1[:,1]*d2[:,0])/np.maximum(np.linalg.norm(d1,axis=1)**3,1e-9)
def tang(t,i):
    a=t[max(0,i-3)]; b=t[min(len(t)-1,i+3)]; d=b-a; return d/np.linalg.norm(d)
def hermite(p0,m0,p1,m1,n=60):
    s=np.linspace(0,1,n)[:,None]
    h00=2*s**3-3*s**2+1; h10=s**3-2*s**2+s; h01=-2*s**3+3*s**2; h11=s**3-s**2
    return h00*p0+h10*m0+h01*p1+h11*m1
links=0; fails=0
for ia in range(len(T)):
    for end in (0,1):
        A=T[ia] if end==1 else T[ia][::-1]       # A runs toward its free end
        E=A[-1]; dA=tang(A,len(A)-1)
        best=None
        for ib in range(len(T)):
            if ib==ia: continue
            B=T[ib]; d=np.linalg.norm(B-E,axis=1); j=int(np.argmin(d))
            if d[j]>45 or 0<j<len(B)-1 and False: continue
            if d[j]>45: continue
            g=B[j]-E
            if d[j]>2 and (g/d[j])@dA<math.cos(math.radians(50)): continue
            tb=tang(B,j); c=abs(tb@dA)
            if c<math.cos(math.radians(25)): continue
            if j in (0,len(B)-1) and d[j]>6: 
                # end-to-end near: only if B continues past (not a dead end facing us)
                pass
            if best is None or d[j]<best[0]: best=(d[j],ib,j,tb if tb@dA>0 else -tb)
        if best is None: continue
        dist,ib,j,tb=best; B=T[ib]; sgn=1 if (B[min(len(B)-1,j+1)]-B[max(0,j-1)])@tb>0 else -1
        ok=False
        for back in (15,25,35,50,70):        # points (4 ft) back along A
            if back>=len(A)-2: break
            for ahead in (10,18,28,40):
                k=j+sgn*ahead
                if not (0<=k<len(B)): continue
                Q=A[-1-back]; mQ=tang(A,len(A)-1-back); P=B[k]
                ch=np.linalg.norm(P-Q)
                H=hermite(Q,mQ*ch,P,tb*ch)
                if curv(H)[2:-2].max()<1/RMIN:
                    A2=np.vstack([A[:-1-back],H,]); ok=True; break
            if ok: break
        if ok:
            T[ia]=A2 if end==1 else A2[::-1]; links+=1
        else: fails+=1
print("links",links,"fails",fails)
# radius report
bad=[]
for i,t in enumerate(T):
    k=curv(t)[3:-3]
    if len(k) and k.max()>1/(RMIN*0.9): bad.append((i,round(1/k.max())))
print("tracks",len(T),"below Rmin:",bad[:30], len(bad))
np.save(SPD+"/tr5.npy",np.array(T,dtype=object),allow_pickle=True)
