import re, math, numpy as np
from scipy.spatial import cKDTree
P="/mnt/user-data/outputs/shops/track_data.scad"; s=open(P).read()
s=s[:s.index("TRACK_FURNITURE")] if "TRACK_FURNITURE" in s else s
pieces=[]
for m in re.finditer(r"^\[(\d+),(\d+),\[(.*)\]\]",s,re.M):
    pts=np.array([[float(x),float(y)] for x,y in re.findall(r"\[(-?[\d.]+),(-?[\d.]+)\]",m.group(3))])
    pieces.append((int(m.group(1)),int(m.group(2)),pts))
cuts=sorted({p[0] for p in pieces}|{p[1]+1 for p in pieces}|{0})
def tang(t,i): a=t[max(0,i-3)]; b=t[min(len(t)-1,i+3)]; d=b-a; return d/np.linalg.norm(d)
F={}
for k in range(len(cuts)-1):
    Y=cuts[k]; act=[p[2] for p in pieces if p[0]<=Y<=p[1]]
    if not act: continue
    allp=np.vstack(act); own=np.concatenate([[i]*len(t) for i,t in enumerate(act)]); idx=np.concatenate([np.arange(len(t)) for t in act]); tree=cKDTree(allp)
    for i,t in enumerate(act):
        for e in (0,1):
            a=t if e==1 else t[::-1]; p=a[-1]; d=tang(a,len(a)-1)
            if p[0]<-2580 or p[0]>1280 or p[1]>590 or p[1]<-2440: continue
            nb=[q for q in tree.query_ball_point(p,7) if own[q]!=i]
            if not nb:
                key=("bumper",round(p[0],1),round(p[1],1),round(math.degrees(math.atan2(d[1],d[0])),1))
            else:
                q=min(nb,key=lambda q:np.linalg.norm(allp[q]-p)); B=act[own[q]]; tb=tang(B,idx[q])
                if abs(tb@d)<math.cos(math.radians(10)): continue
                back=a[max(0,len(a)-12)]; side=np.sign(tb[0]*(back-p)[1]-tb[1]*(back-p)[0]) or 1
                sp=None
                for sd in (-side, side):                 # away from the branch if there is room, else the other side
                    c_=allp[q]+np.array([-tb[1],tb[0]])*sd*8.0
                    dd,oo=tree.query(c_,k=8)
                    if all(dv>7.0 or own[o]==own[q] for dv,o in zip(dd,oo)) and min(dd)>7.0: sp=c_; break
                if sp is None: continue
                key=("stand",round(sp[0],1),round(sp[1],1),round(math.degrees(math.atan2(tb[1],tb[0])),1))
            F.setdefault(key,[]).append((cuts[k],cuts[k+1]-1))
rows=[]
for key,ivs in F.items():
    ivs.sort(); a,b=ivs[0]
    for c,d in ivs[1:]:
        if c==b+1: b=d
        else: rows.append((a,b,key)); a,b=c,d
    rows.append((a,b,key))
nb=sum(1 for r in rows if r[2][0]=="bumper"); ns=len(rows)-nb
txt="// end-of-track bumpers at every stub end and a switch stand beside every switch (generated)\n"
txt+="// [first_year, last_year, kind, x, y, heading deg]\nTRACK_FURNITURE = [\n"+",\n".join(f'[{a},{min(b,2999)},"{k[0]}",{k[1]},{k[2]},{k[3]}]' for a,b,k in rows)+"];\n"
open(P,"w").write(s.rstrip()+"\n"+txt)
print("bumpers",nb,"switch stands",ns)
