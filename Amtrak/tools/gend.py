import json,re,os,sys
sys.path.insert(0,'/tmp/cmo'); import dome
tpl=open('/home/claude/work/rsw/tpl/single_level_car.tpl').read()
def clean(s): return re.sub(r'[^A-Za-z0-9 &;,\-\.]','',s).strip()
rows={a['page']:a['row'] for a in json.load(open('/tmp/cmo/all.json'))}
pages=[627,629,631,633,637,641,643,645,647,657,661,663,665,667,669,673,675,677,679,685,687,689]
built=[];skip=[]
for pg in pages:
    a=dome.dome(pg); row=rows[pg]
    if 'domes' not in a: skip.append((pg,a.get('err'))); continue
    D=[d for d in a['domes'] if not (d[2]>17 and not d[3])]
    if not D: skip.append((pg,'dome not found')); continue
    W=[];P=[]
    for f in a['feats']:
        h=f['head']-f['sill']
        if f['w']/max(h,0.1)>4: continue
        if h>=4.5 and f['sill']<5.2: P.append([f['x'],f['w'],3.4,round(f['head'],2),0,0 if f['w']>=4 else 2]); continue
        if f['sill']<5.0: continue
        W.append([f['x'],f['w'],0,f['sill'],f['head']]+([13] if f['round'] else []))
    typ=clean(row['car_type']).upper() or 'DOME CAR'
    nums=clean(row['car_numbers']) or f'p{pg}'
    code=f'AM-10-P{pg:03d}'; title=typ.title()+' '+nums
    former=clean(row['former'])
    slug=re.sub(r'[^a-z0-9]+','_',f"{typ}_{nums}".lower()).strip('_')[:40]
    folder=f"{code} {typ.title()[:28]} {nums[:20]}".strip()
    sills=[w[3] for w in W] or [7.3]; heads=[w[4] for w in W] or [9.6]
    data=(f"CAR_L_BODY = {a['Lbody']};   // CMO-117 p.{pg}, measured on the drawing\nCAR_TRUCK_CTR = {round(a['T'],2)};\n"
          "CAR_DOMES = [\n    "+",\n    ".join(json.dumps(d) for d in D)+"];   // [x0, x1, top, panes[x, w, z0, z1]] ft\n"
          "WINDOWS = [\n    "+",\n    ".join(json.dumps(w) for w in W)+"];\nPANELS = [\n    "+",\n    ".join(json.dumps(p) for p in P)+"];\n"
          f"SPLICE_WIN = [{min(sills)}, {max(heads)}];")
    d=dict(CODE=code,TITLE=title,FAMDIR='Heritage',FOLDER=folder,SLUG=slug,FAM='heritage',NUM=nums.split('-')[0].split(',')[0].strip(),
       PROTO=f"// Prototype: Amtrak heritage {typ.lower()} {nums}"+(f", former {former}" if former else '')+".\n",
       SRC=f"// Sources: Amtrak CMO-117 p.{pg} (full-size diagram), openings and dome measured from the scan (automatic).\n// Dome cross-section and the generic heritage body are ESTIMATE.\n",
       DATA=data,BAND='10.0, 10.6')
    t=tpl
    for k,v in d.items(): t=t.replace('@'+k+'@',v)
    t=t.replace('PHASE   = "VII";','PHASE   = "III";')
    p=f"/home/claude/work/rsw/Heritage/{folder}/scad/{code}_{slug}.scad"
    os.makedirs(os.path.dirname(p),exist_ok=True); open(p,'w').write(t)
    built.append(dict(page=pg,code=code,folder=folder,file=os.path.basename(p),title=title,nw=len(W),np=len(P),L=a['Lbody'],T=round(a['T'],2),domes=[(d[0],d[1],d[2],len(d[3])) for d in D]))
json.dump(dict(built=built,skipped=skip),open('/tmp/cmo/dome_built.json','w'),indent=0,default=float)
print(len(built),skip)
for b in built: print(b['page'],b['L'],b['domes'])
