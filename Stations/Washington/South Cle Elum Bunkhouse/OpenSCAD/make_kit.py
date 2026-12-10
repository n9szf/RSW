#!/usr/bin/env python3
"""Make the South Cle Elum bunkhouse kit files (stand-alone per scale) and one STL per kit part and piece.
   python3 make_kit.py <South Cle Elum Bunkhouse folder> [HO,O,G] [jobs]
Each part is cut to the print bed (BED mm); a part with more than one piece gets _p1, _p2 ... files."""
import os, re, subprocess, sys, shutil
from concurrent.futures import ThreadPoolExecutor
B = sys.argv[1]
SCALES = (sys.argv[2] if len(sys.argv) > 2 else "HO,O,G").split(",")
JOBS = int(sys.argv[3]) if len(sys.argv) > 3 else 4
O = os.path.join(B, "OpenSCAD"); K = os.path.join(O, "Kit"); SRC = "South_Cle_Elum_Bunkhouse.scad"
os.makedirs(K, exist_ok=True)
SC = {"G": 29, "O": 48, "HO": 87}
NAMES = {"G": "G SCALE KIT (1:29)", "O": "O SCALE KIT (1:48)", "HO": "HO SCALE KIT (1:87)"}
PARTS = ["gable_east", "gable_west", "wall_south", "wall_north", "wing_east", "wing_west", "wing_north",
         "floor1_front", "floor1_wing", "floor2_front", "floor2_wing", "stair",
         "roof_main_s", "roof_main_n", "roof_wing", "chimney", "porch", "porch_roof", "porch_posts"]
OSC = shutil.which("openscad.com") or shutil.which("openscad") or r"C:\Program Files (x86)\OpenSCAD\openscad.com"
XV = ["xvfb-run", "-a"] if shutil.which("xvfb-run") else []

def kitfile(s):
    t = open(os.path.join(O, SRC)).read()
    t = re.sub(r"^SCALE\s*=\s*\d+;", "SCALE    = %d;" % SC[s], t, count=1, flags=re.M)
    t = "// =====================================================================\n//  %s - made from OpenSCAD/%s\n" % (NAMES[s], SRC) + t
    out = os.path.join(K, SRC.replace(".scad", "_%s.scad" % s)); open(out, "w").write(t); return out

def run(f, out, defs):
    r = subprocess.run(XV + [OSC, "-o", out] + sum([["-D", d] for d in defs], []) + [f], capture_output=True, text=True)
    txt = r.stdout + r.stderr
    m = re.search(r'ECHO: "(\w+): (\d+) piece', txt)
    ok = os.path.exists(out) and os.path.getsize(out) > 0
    print(os.path.basename(out), "OK" if ok else "FAILED", os.path.getsize(out) if ok else txt[-300:], flush=True)
    return int(m.group(2)) if m else 1

def part(s, kf, p):
    d = os.path.join(B, "STL", s)
    base = os.path.join(d, "Bunkhouse_%s_%s" % (s, p))
    n = run(kf, base + ".stl", ['PART="%s"' % p])            # all pieces of the part side by side
    if n > 1:
        os.remove(base + ".stl")
        for k in range(1, n + 1): run(kf, base + "_p%d.stl" % k, ['PART="%s"' % p, "SECTION=%d" % k])

jobs = []
for s in SCALES:
    os.makedirs(os.path.join(B, "STL", s), exist_ok=True)
    kf = kitfile(s)
    jobs += [(s, kf, p) for p in PARTS]
with ThreadPoolExecutor(JOBS) as ex:
    list(ex.map(lambda j: part(*j), jobs))
