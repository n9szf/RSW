import sys, numpy as np, random
sys.path.insert(0,sys.argv[1]); from fit import *
from PIL import Image, ImageDraw
Image.MAX_IMAGE_PIXELS=None
SPD=sys.argv[1]; name=sys.argv[2]; X0,Y0,X1,Y1=map(float,sys.argv[3:7]); fn=sys.argv[7] if len(sys.argv)>7 else "traces.npy"
T=np.load(SPD+"/"+fn,allow_pickle=True)
im=Image.open(PLAN).convert("L")
xs,ys=site2px([X0,X1,X0,X1],[Y0,Y0,Y1,Y1]); a,b,c,d=int(min(xs)),int(min(ys)),int(max(xs)),int(max(ys))
s=1300/max(c-a,d-b)
im=im.crop((a,b,c,d)).convert("RGB").resize((int((c-a)*s),int((d-b)*s)))
im=Image.blend(im,Image.new("RGB",im.size,"white"),0.45)
dr=ImageDraw.Draw(im); random.seed(1)
for k,t in enumerate(T):
    t=np.asarray(t,float)
    if fn!="traces.npy": t=np.array(site2px(t[:,0],t[:,1])).T
    col=tuple(random.randint(0,200) for _ in range(3))
    P=[((x-a)*s,(y-b)*s) for x,y in t]
    if all(not(0<=x<im.size[0] and 0<=y<im.size[1]) for x,y in P): continue
    dr.line(P,fill=col,width=3)
    m=P[len(P)//2]; dr.text((m[0]+3,m[1]-10),str(k),fill=col)
for X in range(int(X0//100*100),int(X1)+1,100):
    p=site2px(X,Y1); dr.text(((p[0]-a)*s+2,(p[1]-b)*s+2),str(X),fill=(255,0,0))
for Y in range(int(Y0//100*100),int(Y1)+1,100):
    p=site2px(X0,Y); dr.text(((p[0]-a)*s+2,(p[1]-b)*s+2),str(Y),fill=(0,0,255))
im.save(f"{SPD}/o_{name}.png")
