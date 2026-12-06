import json,re,os,sys
sys.path.insert(0,'/tmp/cmo'); import parse
tpl=open('/home/claude/work/rsw/tpl/single_level_car.tpl').read()
def clean(s): return re.sub(r'[^A-Za-z0-9 &;,\-\.]','',s).strip()
rows={a['page']:a['row'] for a in json.load(open('/tmp/cmo/all.json'))}
built=[];skip=[]
for pg in [683,691,693,695,697,699,701,703,705,707]:
    a=parse.full(pg,15.0); row=rows[pg]
    if 'feats' not in a or a['T']<40: skip.append((pg,a.get('err','truck'))); continue
    W=[];P=[]
    for f in a['feats']:
        h=f['head']-f['sill']
        if f['w']/max(h,0.1)>4: continue
        if h>=4.5 and f['sill']<5.2: P.append([f['x'],f['w'],3.4,round(f['head'],2),0,0 if f['w']>=4 else 2]); continue
        if f['sill']<4.5: continue
        W.append([f['x'],f['w'],0,f['sill'],f['head']]+([13] if f['round'] else []))
    typ=clean(row['car_type']).upper().replace('81-LEVEL','BI-LEVEL') or 'HIGH-LEVEL CAR'
    nums=clean(row['car_numbers']) or f'p{pg}'
    code=f'AM-10-P{pg:03d}'; title=typ.title()+' '+nums; former=clean(row['former'])
    slug=re.sub(r'[^a-z0-9]+','_',f"{typ}_{nums}".lower()).strip('_')[:40]
    folder=f"{code} {typ.title()[:28]} {nums[:20]}".strip()
    data=("WINDOWS = [\n    "+",\n    ".join(json.dumps(w) for w in W)+"];\nPANELS = [\n    "+",\n    ".join(json.dumps(p) for p in P)+"];\n"
          f"SPLICE_WIN = [{min([w[3] for w in W] or [7])}, {max([w[4] for w in W] or [9])}];")
    d=dict(CODE=code,TITLE=title,FAMDIR='Heritage',FOLDER=folder,SLUG=slug,FAM='hilevel',NUM=nums.split('-')[0].split(',')[0].strip(),
       PROTO=f"// Prototype: Amtrak heritage {typ.lower()} {nums}"+(f", former {former}" if former else '')+".\n",
       SRC=f"// Sources: Amtrak CMO-117 p.{pg} (full-size diagram), openings measured from the scan (automatic).\n// Hi-level cross-section ESTIMATE (about 15 ft 6 in high).\n",
       DATA=data,BAND='10.0, 10.6')
    t=tpl
    for k,v in d.items(): t=t.replace('@'+k+'@',v)
    t=t.replace('PHASE   = "VII";','PHASE   = "III";')
    pre=f"// car size: set before the shell is included (OpenSCAD reads top-level values in order)\nCAR_L_BODY = {a['Lbody']};   // CMO-117 p.{pg}, measured on the drawing\nCAR_TRUCK_CTR = {round(a['T'],2)};\n"
    i=t.index('include <'); i=t.rindex('\n',0,i)+1; t=t[:i]+pre+t[i:]
    p=f"/home/claude/work/rsw/Heritage/{folder}/scad/{code}_{slug}.scad"
    os.makedirs(os.path.dirname(p),exist_ok=True); open(p,'w').write(t)
    built.append(dict(page=pg,code=code,folder=folder,file=os.path.basename(p),title=title,nw=len(W),np=len(P),L=a['Lbody'],T=round(a['T'],2)))
json.dump(dict(built=built,skipped=skip),open('/tmp/cmo/hl_built.json','w'),indent=0,default=float)
print(len(built),skip); [print(b['page'],b['title'],b['L'],b['T'],b['nw'],b['np']) for b in built]
