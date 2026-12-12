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
seeds=[]
X0,X1,Y0,Y1=-2650,450,-2500,560
for horiz in (True,False):
    for c in range(Y0 if horiz else X0, Y1 if horiz else X1, 40):
        if horiz: (pa,pb),(qa,qb)=site2px([X0,X1],[c,c])
        else: (pa,pb),(qa,qb)=site2px([c,c],[Y0,Y1])
        n=int(max(abs(pb-pa),abs(qb-qa))); xs=np.linspace(pa,pb,n); ys=np.linspace(qa,qb,n)
        xi=xs.round().astype(int); yi=ys.round().astype(int); ok=(xi>=0)&(xi<W)&(yi>=0)&(yi<H)
        v=np.zeros(n,bool); v[ok]=D[yi[ok],xi[ok]]
        rr=[];i=0
        while i<n:
            if v[i]:
                j=i
                while j+1<n and v[j+1]: j+=1
                if j-i<=3: rr.append((i+j)/2)
                i=j+1
            else: i+=1
        for a,b in zip(rr,rr[1:]):
            if 6<=b-a<=11: m=int((a+b)/2); seeds.append((xs[m],ys[m]))
print("seeds",len(seeds))
cover=np.zeros((H//3+1,W//3+1),bool)
def cov(p): x,y=int(p[0]//3),int(p[1]//3); return 0<=x<cover.shape[1] and 0<=y<cover.shape[0] and cover[y,x]
traces=[]
for sx,sy in seeds:
    if cov((sx,sy)): continue
    best=None
    for ang in range(0,180,3):     # direction where pairs continue both ways
        d=np.array([math.cos(math.radians(ang)),math.sin(math.radians(ang))]); n=np.array([-d[1],d[0]])
        m0=pair_mid(np.array([sx,sy]),n,9)
        if m0 is None or abs(m0)>3: continue
        sc=0
        for t in (-12,-6,6,12):
            m=pair_mid(np.array([sx,sy])+d*t,n,9)
            if m is not None and abs(m-m0)<2: sc+=1
        if best is None or sc>best[0]: best=(sc,d,m0)
    if best is None or best[0]<4: continue
    d=best[1]; p=np.array([sx,sy])+np.array([-d[1],d[0]])*best[2]
    a=follow(p,d.copy()); b=follow(p,-d.copy())
    pts=np.vstack([b[::-1],a[1:]])
    L=np.sum(np.linalg.norm(np.diff(pts,axis=0),axis=1))*aa
    if L<60: continue
    traces.append(pts)
    for q in pts:
        x,y=int(q[0]//3),int(q[1]//3); cover[max(0,y-2):y+3,max(0,x-2):x+3]=True
print("traces",len(traces), "total ft", sum(np.sum(np.linalg.norm(np.diff(t,axis=0),axis=1)) for t in traces)*aa)
# to site coords
S=[np.array(px2site(t[:,0],t[:,1])).T for t in traces]
np.save(SPD+"/tr2.npy",np.array(S,dtype=object),allow_pickle=True)
