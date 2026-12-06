import parse,cv2,numpy as np,json
def dome(p):
    a=parse.full(p)
    if 'feats' not in a: return a
    im=parse.page_img(p); s=a['s']; rail=a['rail']; xm=sum(a['tc'])/2; e0=a['ends'][0]+0.45
    bw=(im<150).astype(np.uint8)
    X=lambda x:(x-xm)/s-e0; Z=lambda y:(rail-y)/s
    xa=int(xm+a['ends'][0]*s)+5; xb=int(xm+a['ends'][1]*s)-5
    ya=int(rail-17.5*s); yb=int(rail-14.2*s)
    col=bw[ya:yb,xa:xb].sum(0)
    on=np.where(col>2)[0]
    if len(on)==0: return dict(a,err='no dome')
    # longest run of dome columns (allow gaps of 0.7 ft)
    runs=[[on[0],on[0]]]
    for x in on[1:]:
        if x-runs[-1][1]<=0.7*s: runs[-1][1]=x
        else: runs.append([x,x])
    runs=[r for r in runs if (r[1]-r[0])/s>6]
    domes=[]
    for r0,r1 in runs:
        sub=bw[ya:yb,xa+r0:xa+r1+1]; rows=np.where(sub.sum(1)>0.3*(r1-r0))[0]
        top=Z(ya+rows.min()) if len(rows) else 15.5
        # panes: white enclosed areas between z 13.0 and top
        y0=int(rail-(top+0.2)*s); y1=int(rail-12.9*s); c=1-bw[y0:y1,xa+r0:xa+r1+1]
        n,lab,st,cen=cv2.connectedComponentsWithStats(c.astype(np.uint8),connectivity=4)
        panes=[]
        for i in range(1,n):
            x,y,w,h,ar=st[i]
            if x==0 or y==0 or x+w>=c.shape[1] or y+h>=c.shape[0]: continue
            if w/s<0.5 or h/s<0.4 or w/s>8 or ar/(w*h)<0.5: continue
            xc=X(xa+r0+x+w/2)
            panes.append([round(xc,2),round(w/s,2),round(Z(y0+y+h),2),round(Z(y0+y),2)])
        domes.append([round(X(xa+r0),2),round(X(xa+r1),2),round(top,2),sorted(panes)])
    a['domes']=domes; return a
if __name__=='__main__':
    import sys
    for p in sys.argv[1:]:
        a=dome(int(p)); print(p,a.get('err'),a.get('Lbody'),[(d[0],d[1],d[2],len(d[3])) for d in a.get('domes',[])])
