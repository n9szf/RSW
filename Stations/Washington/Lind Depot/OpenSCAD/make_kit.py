# Make the stand-alone Lind depot kit files and (optionally) the STLs - Rib Side Works, 9 Dec 2026.
# Run from anywhere:  python3 make_kit.py          (kit .scad files only)
#                     python3 make_kit.py stl      (also export every kit part to ../STL/<G|O|HO>, needs openscad)
import os, re, sys, subprocess, shutil
from concurrent.futures import ThreadPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(HERE, "Lind_Depot.scad"), encoding="utf-8").read()
PARTS = ["wall2_track", "wall2_town", "end2_west", "end2_east", "wallf_track", "wallf_town", "endf_east",
         "bay", "bay_roof", "roof2", "rooff", "chimneys", "porch", "floor", "interior", "upper_floor", "platform"]
os.makedirs(os.path.join(HERE, "Kit"), exist_ok=True)
jobs = []
for tag, sc in (("G", 29), ("O", 48), ("HO", 87)):
    t = re.sub(r"^SCALE    = \d+;", f"SCALE    = {sc};", src, count=1, flags=re.M)
    name = {"G": "G SCALE KIT (1:29)", "O": "O SCALE KIT (1:48)", "HO": "HO SCALE KIT (1:87)"}[tag]
    t = t.replace("// =====================================================================\n",
                  f"// =====================================================================\n//  {name} - stand-alone, made from OpenSCAD/Lind_Depot.scad\n", 1)
    kf = os.path.join(HERE, "Kit", f"Lind_Depot_{tag}.scad")
    open(kf, "w", encoding="utf-8", newline="\n").write(t)
    print("wrote", kf)
    out = os.path.join(HERE, "..", "STL", tag); os.makedirs(out, exist_ok=True)
    for p in PARTS: jobs.append((kf, p, os.path.join(out, f"Lind_Depot_{tag}_{p}.stl")))
if len(sys.argv) > 1 and sys.argv[1] == "stl":
    osc = shutil.which("openscad") or shutil.which("openscad.com") or r"C:\Program Files\OpenSCAD\openscad.com"
    def run(j):
        kf, p, o = j
        r = subprocess.run([osc, "-D", f'PART="{p}"', "-o", o, kf], capture_output=True, text=True)
        e = [l for l in r.stderr.splitlines() if "piece" in l or "ERROR" in l]
        return f"{os.path.basename(o)}: {'; '.join(e)}"
    with ThreadPoolExecutor(os.cpu_count() or 4) as ex:
        for line in ex.map(run, jobs): print(line, flush=True)
