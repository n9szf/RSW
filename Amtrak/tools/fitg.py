import numpy as np, json, sys
from scipy.optimize import least_squares
d=json.loads(sys.argv[1]); L=83.67; E0,E1=d["ends"]
st=np.array([a for a,b in d["up"]],float); en=np.array([b for a,b in d["up"]],float); n=len(st)
idx=np.array(d.get("idx",list(range(n))),float)
def g(p):
    A,C,x0,P,W=p;B=E0;f=lambda u:(A*u+B)/(C*u+1);u=x0+idx*P
    r=np.r_[f(u)-st,f(u+W)-en,(f(L)-E1)*2]
    return r[~np.isnan(r)]
s=least_squares(g,[15,0.0005,5,6.8,5.5]);A,C,x0,P,W=s.x
print("x0 %.2f P %.2f W %.2f maxres %.1f px"%(x0,P,W,np.abs(s.fun).max()))
inv=lambda x:(x-E0)/(A-C*x)
for nme,a,b in d["pts"]: print(nme, round(inv(a),1), round(inv(b),1))
