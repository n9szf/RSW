import json,cv2,numpy as np,os,parse
r=json.load(open('all.json')); os.makedirs('ov',exist_ok=True)
for a in r:
    if 'feats' not in a: continue
    im=cv2.cvtColor(parse.page_img(a['page']),cv2.COLOR_GRAY2BGR); s=a['s']; rail=a['rail']; xm=sum(a['tc'])/2
    e0=a['ends'][0]+0.45
    X=lambda f:int(xm+(e0+f)*s); Z=lambda z:int(rail-z*s)
    for f in a['feats']:
        cv2.rectangle(im,(X(f['x']-f['w']/2),Z(f['head'])),(X(f['x']+f['w']/2),Z(f['sill'])),(0,0,255),2)
    for e in a['ends']: cv2.line(im,(int(xm+e*s),Z(14)),(int(xm+e*s),Z(2)),(0,180,0),2)
    for t in a['tc']: cv2.line(im,(int(t),Z(4)),(int(t),Z(-1)),(255,0,0),2)
    y0=max(0,Z(16)); c=im[y0:Z(-1.5)]
    c=cv2.resize(c,(700,int(700*c.shape[0]/c.shape[1])))
    cv2.putText(c,str(a['page']),(5,25),cv2.FONT_HERSHEY_SIMPLEX,0.8,(255,0,255),2)
    cv2.imwrite(f"ov/{a['page']:03d}.jpg",c,[cv2.IMWRITE_JPEG_QUALITY,70])
