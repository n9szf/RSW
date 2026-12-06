import json,re,subprocess,os
r=json.load(open('all.json'))
tpl=open('/home/claude/work/rsw/tpl/single_level_car.tpl').read()
out=[];skip=[]
def clean(s): return re.sub(r'[^A-Za-z0-9 &;,\-\.]','',s).strip()
for a in r:
    pg=a['page']; row=a['row']; typ=clean(row['car_type']).upper()
    if pg in (277,355): skip.append((pg,'already AM-10-01/02')); continue
    if 'feats' not in a: skip.append((pg,a.get('err'))); continue
    if a['T']<40 or a['Lbody']<45: skip.append((pg,'truck/ends not found')); continue
    if re.search(r'DOME|LEVEL|81-LEVEL',typ): skip.append((pg,'dome or hi-level: needs own shell')); continue
    W=[];P=[]
    for f in a['feats']:
        h=f['head']-f['sill']
        if f['w']/max(h,0.1)>4: continue                      # letterboards, name boards
        if h>=4.5 and f['sill']<5.2:
            P.append([f['x'],f['w'],3.4,round(f['head'],2),0,0 if f['w']>=4 else 2]); continue
        if f['sill']<5.0: continue                               # skirt panels
        W.append([f['x'],f['w'],0,f['sill'],f['head']]+([13] if f['round'] else []))
    if not W and not P: skip.append((pg,'no openings')); continue
    nums=clean(row['car_numbers']) or f'p{pg}'
    code=f'AM-10-P{pg:03d}'
    title=(typ.title() or 'Heritage car')+' '+nums
    former=clean(row['former']); bld=clean(row['builder']); dt=clean(row['date'])
    slug=re.sub(r'[^a-z0-9]+','_',f"{typ or 'car'}_{nums}".lower()).strip('_')[:40]
    folder=f"{code} {(typ.title() or 'Car')[:28]} {nums[:20]}".strip()
    sills=[w[3] for w in W] or [7.3]; heads=[w[4] for w in W] or [9.6]
    data=(f"CAR_L_BODY = {a['Lbody']};   // CMO-117 p.{pg}, measured on the drawing\n"
          f"CAR_TRUCK_CTR = {round(a['T'],2)};\n"
          "WINDOWS = [\n    "+",\n    ".join(json.dumps(w) for w in W)+"];\n"
          "PANELS = [\n    "+",\n    ".join(json.dumps(p) for p in P)+"];\n"
          f"SPLICE_WIN = [{min(sills)}, {max(heads)}];")
    d=dict(CODE=code,TITLE=title,FAMDIR='Heritage',FOLDER=folder,SLUG=slug,FAM='heritage',NUM=nums.split('-')[0].split(',')[0].strip(),
       PROTO=f"// Prototype: Amtrak heritage {typ.lower() or 'car'} {nums}"+(f", former {former}" if former else '')+(f", built {bld} {dt}" if bld or dt else '')+".\n",
       SRC=f"// Sources: Amtrak CMO-117 Equipment Plan and Data Manual p.{pg} (full-size diagram), openings measured from the scan\n// at {round(a['s'],2)} px/ft (automatic). Cross-section is the generic heritage shape (ESTIMATE).\n",
       DATA=data,BAND='10.0, 10.6')
    t=tpl
    for k,v in d.items(): t=t.replace('@'+k+'@',v)
    t=t.replace('PHASE   = "VII";','PHASE   = "III";')
    p=f"/home/claude/work/rsw/Heritage/{folder}/scad/{code}_{slug}.scad"
    os.makedirs(os.path.dirname(p),exist_ok=True); open(p,'w').write(t)
    out.append(dict(page=pg,code=code,folder=folder,file=os.path.basename(p),title=title,nw=len(W),np=len(P),L=a['Lbody'],T=round(a['T'],2),note=a.get('endnote','')))
json.dump(dict(built=out,skipped=skip),open('heritage_built.json','w'),indent=0)
print(len(out),'built',len(skip),'skipped'); print(skip)
