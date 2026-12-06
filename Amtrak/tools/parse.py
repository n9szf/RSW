import cv2, numpy as np, re, subprocess, sys, json, os
PDF='/mnt/user-data/uploads/Amtrak_Equip_Plan_and_Spec_Data_for_Cars.pdf'
DPI=150
def page_img(p):
    f=f'/tmp/cmo/w/p{p}.png'
    if not os.path.exists(f):
        subprocess.run(['pdftoppm','-f',str(p),'-l',str(p),'-r',str(DPI),'-gray','-png','-singlefile',PDF,f[:-4]],check=True)
    return cv2.imread(f,0)
def ocr_dims(im,y0,y1):
    f=f'/tmp/cmo/w/dim{os.getpid()}.png'; c=im[y0:y1]; c=cv2.resize(c,None,fx=2,fy=2); cv2.imwrite(f,c)
    t=subprocess.run(['tesseract',f,'-','--psm','6'],capture_output=True,text=True,errors='replace').stdout
    v=[]
    for m in re.finditer(r"(\d{1,2})\s*[-'·:.,´`’]+\s*(\d{1,2})(?!\d)",t):
        ft,inch=int(m.group(1)),int(m.group(2))
        if inch<12: v.append(ft+inch/12)
    return v,t
def analyse(p):
    im=page_img(p); H,Wd=im.shape
    top=im[:int(H*0.5)]
    bw=(top<140).astype(np.uint8)
    # wheels
    g=cv2.GaussianBlur(top,(5,5),1)
    cir=cv2.HoughCircles(g,cv2.HOUGH_GRADIENT,dp=1,minDist=25,param1=100,param2=28,minRadius=14,maxRadius=32)
    cir=[] if cir is None else [c for c in cir[0].tolist() if 0.24*H<c[1]<0.40*H]
    # keep circles in a common row (most common y)
    if not cir: return {'page':p,'err':'no wheels'}
    best=None
    for c0 in cir:
        grp=[c for c in cir if abs(c[1]-c0[1])<10]
        if len(grp)>=4 and (best is None or c0[1]>best): best=c0[1]
    if best is None: return {'page':p,'err':'no wheel row'}
    cir=[c for c in cir if abs(c[1]-best)<10]; ymed=np.median([c[1] for c in cir])
    xs=sorted(c[0] for c in cir); r=np.median([c[2] for c in cir])
    mid=(xs[0]+xs[-1])/2
    L=[x for x in xs if x<mid]; R=[x for x in xs if x>mid]
    if not L or not R: return {'page':p,'err':'wheel groups'}
    tc=[np.mean(L),np.mean(R)]; axles=max(len(L),len(R))
    rail=ymed+r
    # dims
    vals,txt=ocr_dims(im,int(rail)-15,int(rail)+130)
    T=[v for v in vals if 50<=v<=72]
    T=T[0] if T else (tc[1]-tc[0])/16.35
    s=(tc[1]-tc[0])/T   # px per ft
    # body band: long horizontal lines above wheels
    rows=bw[:int(ymed)].sum(1)
    long=[y for y in range(len(rows)) if rows[y]>0.55*(tc[1]-tc[0])*1.3]
    # body ends: columns with long vertical dark runs between body top and sill
    return {'page':p,'T':T,'s':s,'tc':tc,'rail':rail,'axles':axles,'r':r,'long':long[:3]+long[-3:]}
if __name__=='__main__':
    for p in sys.argv[1:]: print(json.dumps(analyse(int(p)),default=float))

S0=16.35
def full(p, zmax=12.6):
    a=analyse(p)
    if 'err' in a and 'vals' not in a: return a
    im=page_img(p)
    if 'err' in a:   # no truck-centre text: use the nominal scale and wheel positions
        return a
    # choose T so the scale is closest to nominal
    vals,_=ocr_dims(im,int(a['rail'])-15,int(a['rail'])+130)
    tcpx=a['tc'][1]-a['tc'][0]
    cands=[v for v in vals if 45<=v<=75]
    T=min(cands,key=lambda v:abs(tcpx/v-S0)) if cands else tcpx/S0
    s=tcpx/T
    if abs(s/S0-1)>0.02: T=tcpx/S0; s=S0; a['Tnote']='nominal scale'
    a['T']=T; a['s']=s
    rail=a['rail']; xm=(a['tc'][0]+a['tc'][1])/2
    z=lambda y:(rail-y)/s; X=lambda x:(x-xm)/s
    # body ends: scan the row at z=8 ft for the outermost long vertical dark lines
    bw=(im<150).astype(np.uint8)
    y8=int(rail-8*s); y5=int(rail-5*s); y11=int(rail-11*s)
    col=bw[y11:y5].sum(0)
    yl0=int(rail-2.6*s); yl1=int(rail-1.4*s); low=bw[yl0:yl1].sum(0)
    hh=int(rail+1*s); fr=np.where(bw[int(rail-13*s):hh].sum(0)>0.85*(hh-int(rail-13*s)))[0]
    tall=[x for x in np.where(col>0.6*(y5-y11))[0] if low[x]<0.8*(yl1-yl0) and (len(fr)==0 or np.abs(fr-x).min()>6)]
    if len(tall)==0: tall=[int(xm-(T/2+11.9)*s),int(xm+(T/2+11.9)*s)]; a['endnote']='ends assumed'
    cl=[[tall[0]]]
    for x in tall[1:]:
        if x-cl[-1][-1]<=0.6*s: cl[-1].append(x)
        else: cl.append([x])
    left=[c for c in cl if X(c[0])<0]; right=[c for c in cl if X(c[-1])>0]
    if not left: left=[[int(xm-(T/2+11.9)*s)]]; a['endnote']='ends assumed'
    if not right: right=[[int(xm+(T/2+11.9)*s)]]; a['endnote']='ends assumed'
    ends=[X((left[0][0]+left[0][-1])/2),X((right[-1][0]+right[-1][-1])/2)]
    # body top: highest row above y11 with dark run across the middle
    # windows: white enclosed components inside the body side
    y0=int(rail-zmax*s); y1=int(rail-3.6*s)
    x0=int(xm+ends[0]*s)+3; x1=int(xm+ends[1]*s)-3
    sub=1-bw[y0:y1,x0:x1]
    n,lab,st,cen=cv2.connectedComponentsWithStats(sub.astype(np.uint8),connectivity=4)
    feats=[]
    for i in range(1,n):
        x,y,w,h,ar=st[i]
        if x==0 or y==0 or x+w>=sub.shape[1] or y+h>=sub.shape[0]: continue   # touches crop edge -> open area
        wf,hf=w/s,h/s
        if wf<0.6 or hf<0.6 or wf>9 or hf>9: continue
        fill=ar/(w*h)
        if fill<0.55: continue
        xa=X(x0+x); xb=X(x0+x+w); zt=z(y0+y); zb=z(y0+y+h)
        feats.append(dict(x=round((xa+xb)/2-ends[0]-0.45,2),w=round(wf,2),sill=round(zb,2),head=round(zt,2),round=fill<0.84))
    a.update(ends=[round(e,2) for e in ends],Lbody=round(ends[1]-ends[0]-0.9,2),feats=sorted(feats,key=lambda f:f['x']))
    return a
