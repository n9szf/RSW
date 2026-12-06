import sys,json,os
d=json.load(open(sys.argv[1]))
t=open('/home/claude/work/rsw/tpl/single_level_car.tpl').read()
for k,v in d.items(): t=t.replace('@'+k+'@',v)
out=f"/home/claude/work/rsw/{d['FAMDIR']}/{d['FOLDER']}/scad/{d['CODE']}_{d['SLUG']}.scad"
os.makedirs(os.path.dirname(out),exist_ok=True); open(out,'w').write(t); print(out)
