import json,os,re
tpl=open('/home/claude/work/rsw/tpl/single_level_car.tpl').read()
W=lambda l,s0,s1:",\n    ".join(f"[{x}, {w}, 0, {s0}, {s1}]" for x,w in l)
cars=[
 (41,'AM-10-P041','Baggage 1301-1303','baggage_1301_1303','1301','former USA (US Army) 89640, 89644, 89645',52.54,36.17,
  "WINDOWS = [[26.15, 1.7, 0, 7.8, 9.5]];\nPANELS = [[26.2, 6.2, 3.6, 11.2, 0, 0]];\nSPLICE_WIN = [7.8, 9.5];"),
 (509,'AM-10-P509','Coach-Articulated 7528-7532','coach_articulated_7528_7532','7528','former SP 2463, 2467, 2469 (articulated pair with 7529-7533)',62.33,47.5,
  "WINDOWS = [\n    "+W([[11.31,3.44],[16.68,4.59],[22.68,4.69],[28.52,4.69],[34.57,4.69],[40.51,4.69],[46.4,4.8],[51.93,2.09],[56.1,2.09],[60.48,2.09]],6.9,9.3)+"];\nPANELS = [[1.82, 3.65, 3.4, 11.0, 0, 2]];\nSPLICE_WIN = [6.9, 9.3];"),
 (511,'AM-10-P511','Coach-Articulated 7529-7533','coach_articulated_7529_7533','7529','former SP 2464, 2468, 2470 (articulated pair with 7528-7532)',62.33,47.5,
  "WINDOWS = [\n    "+W([[2.13,1.77],[6.24,1.87],[10.3,1.87],[15.82,4.58],[22.01,4.68],[28.15,4.68],[34.18,4.68],[40.32,4.68],[46.25,4.68],[51.87,3.85]],6.9,9.3)+"];\nPANELS = [[60.3, 3.64, 3.4, 11.0, 0, 2]];\nSPLICE_WIN = [6.9, 9.3];"),
]
out=[]
for pg,code,title,slug,num,former,L,T,data in cars:
    folder=f"{code} {title}"
    d=dict(CODE=code,TITLE=title,FAMDIR='Heritage',FOLDER=folder,SLUG=slug,FAM='heritage',NUM=num,
      PROTO=f"// Prototype: Amtrak heritage {title.lower()}, {former}.\n",
      SRC=f"// Sources: Amtrak CMO-117 p.{pg} (full-size diagram, drawn at a larger scale than most pages), measured by hand from the scan.\n"+("// Articulated: the shared truck is under the plain end; the model puts its trucks symmetric (ESTIMATE).\n" if pg!=41 else "// Short baggage car (54 ft 2 in over couplers, 36 ft 2 in truck centres).\n"),
      DATA=data,BAND='10.0, 10.6')
    t=tpl
    for k,v in d.items(): t=t.replace('@'+k+'@',v)
    t=t.replace('PHASE   = "VII";','PHASE   = "III";')
    pre=f"// car size: set before the shell is included (OpenSCAD reads top-level values in order)\nCAR_L_BODY = {L};   // CMO-117 p.{pg}\nCAR_TRUCK_CTR = {T};\n"
    i=t.index('include <'); i=t.rindex('\n',0,i)+1; t=t[:i]+pre+t[i:]
    p=f"/home/claude/work/rsw/Heritage/{folder}/scad/{code}_{slug}.scad"
    os.makedirs(os.path.dirname(p),exist_ok=True); open(p,'w').write(t)
    out.append(dict(page=pg,code=code,folder=folder,file=os.path.basename(p),title=title,nw=data.count('[')-2,np=1,L=L,T=T))
json.dump(out,open('/tmp/cmo/three_built.json','w'))
print('ok')
