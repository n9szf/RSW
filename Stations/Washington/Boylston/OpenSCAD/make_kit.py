#!/usr/bin/env python3
"""Make the Boylston kit files (stand-alone per scale) and STLs. Run from anywhere:
   python3 make_kit.py <Boylston folder>"""
import os, re, subprocess, sys
B = sys.argv[1]
O = os.path.join(B, "OpenSCAD"); K = os.path.join(O, "Kit")
os.makedirs(K, exist_ok=True)
common = open(os.path.join(B, "..", "..", "_common", "rsw_depot.scad")).read()
SC = {"G": 29, "O": 48, "HO": 87}
NAMES = {"G": "G SCALE KIT (1:29)", "O": "O SCALE KIT (1:48)", "HO": "HO SCALE KIT (1:87)"}
DEPOT_PARTS = ["wall_track", "wall_town", "end_west", "end_east", "bay", "floor", "roof", "chimneys", "brackets", "platform"]
def kitfile(src, s, inline):
    t = open(os.path.join(O, src)).read()
    t = re.sub(r"^SCALE\s*=\s*\d+;", "SCALE   = %d;" % SC[s], t, count=1, flags=re.M)
    if inline:
        t = t.replace("include <../../../_common/rsw_depot.scad>",
                      "// ---- rsw_depot.scad (inlined so this kit file stands alone) ----\n" + common + "\n// ---- end rsw_depot.scad ----")
    t = "// =====================================================================\n//  %s - stand-alone, made from OpenSCAD/%s\n" % (NAMES[s], src) + t
    out = os.path.join(K, src.replace(".scad", "_%s.scad" % s))
    open(out, "w").write(t); return out
def run(f, out, defs):
    args = ["openscad", "-o", out] + sum([["-D", d] for d in defs], []) + [f]
    r = subprocess.run(["xvfb-run", "-a"] + args, capture_output=True, text=True)
    simple = "yes" if "Simple:        yes" in (r.stdout + r.stderr) else ("no" if "Simple:" in (r.stdout + r.stderr) else "?")
    ok = os.path.exists(out) and os.path.getsize(out) > 0
    print(os.path.basename(out), "OK" if ok else "FAILED", "simple=" + simple, os.path.getsize(out) if ok else "", flush=True)
for s in ["HO", "O", "G"]:
    d = os.path.join(B, "STL", s); os.makedirs(d, exist_ok=True)
    kd = kitfile("Boylston_Depot.scad", s, True)
    kp = kitfile("Boylston_Tunnel45_Portal.scad", s, False)
    for p in DEPOT_PARTS:
        run(kd, os.path.join(d, "Boylston_Depot_%s_%s.stl" % (s, p)), ['PART="%s"' % p])
    if s == "G":
        for sec in ["LL", "LR", "UL", "UR"]:
            run(kp, os.path.join(d, "Boylston_Tunnel45_%s_face_%s.stl" % (s, sec)), ['PART="face"', 'PRINT=true', 'SECTION="%s"' % sec])
    else:
        run(kp, os.path.join(d, "Boylston_Tunnel45_%s_face.stl" % s), ['PART="face"', 'PRINT=true'])
    run(kp, os.path.join(d, "Boylston_Tunnel45_%s_liner.stl" % s), ['PART="liner"', 'PRINT=true'])
