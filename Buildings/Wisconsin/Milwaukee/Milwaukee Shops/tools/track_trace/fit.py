import json, numpy as np
aa,bb,tx,ty=[0.6030546023903607, 0.0050878031961474335, -3190.895898333478, 1109.237868750453]   # 1944 plan -> DNR frame
def px2site(px,py):
    p=np.asarray(px,float); q=-np.asarray(py,float)
    return aa*p-bb*q+tx, bb*p+aa*q+ty
def site2px(X,Y):
    X=np.asarray(X,float)-tx; Y=np.asarray(Y,float)-ty
    d=aa*aa+bb*bb
    p=(aa*X+bb*Y)/d; q=(-bb*X+aa*Y)/d
    return p,-q
PLAN=r"C:\Users\tomfl\OneDrive\Documents\Research Library\RSW\Milwaukee Shops\Flickr group - Menomonee Valley Shops and Yards\01 Plans and track diagrams\MilwShops Plan 1944 Oct 14_15014264285.jpg"   # private reference
