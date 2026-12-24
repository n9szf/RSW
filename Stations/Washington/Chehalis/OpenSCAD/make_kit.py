# Make the stand-alone Chehalis depot kit files (rsw_depot.scad inlined) - Rib Side Works, 24 Dec 2026.
# Run from anywhere:  python3 make_kit.py          (writes Kit/Chehalis_Depot_<G|O|HO>.scad)
#                     python3 make_kit.py stl      (also exports every kit part to ../STL/<scale>/ with OpenSCAD)
import os, re, sys, shutil, subprocess
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(HERE, "Chehalis_Depot.scad"), encoding="utf-8").read()
lib = open(os.path.join(HERE, "..", "..", "..", "_common", "rsw_depot.scad"), encoding="utf-8").read()
PARTS = ["wall_track", "wall_track_step", "wall_track_baggage", "wall_street", "wall_street_baggage", "wall_step",
         "end_south", "end_north",
         "bay_track", "bay_street", "porch_frame", "porch_glazing"] + ["roof_%d" % n for n in range(1, 12)] + \
        ["entrance_columns", "chimney", "signs", "brackets", "platform", "floor", "interior"]
os.makedirs(os.path.join(HERE, "Kit"), exist_ok=True)
osc = shutil.which("openscad.com") or shutil.which("openscad") or r"C:\Program Files\OpenSCAD\openscad.com"
for tag, sc in (("G", 29), ("O", 48), ("HO", 87)):
    t = src.replace("include <../../../_common/rsw_depot.scad>",
                    "// ---- rsw_depot.scad (inlined so this kit file stands alone) ----\n" + lib.rstrip() +
                    "\n// ---- end rsw_depot.scad ----\n", 1)
    t = re.sub(r"^SCALE   = \d+;", f"SCALE   = {sc};", t, count=1, flags=re.M)
    name = {"G": "G SCALE KIT (1:29)", "O": "O SCALE KIT (1:48)", "HO": "HO SCALE KIT (1:87)"}[tag]
    t = t.replace("// =====================================================================\n",
                  f"// =====================================================================\n//  {name} - stand-alone, made from OpenSCAD/Chehalis_Depot.scad\n", 1)
    kf = os.path.join(HERE, "Kit", f"Chehalis_Depot_{tag}.scad")
    open(kf, "w", encoding="utf-8", newline="\n").write(t)
    print("wrote", kf)
    if "stl" in sys.argv[1:]:
        out = os.path.join(HERE, "..", "STL", tag)
        os.makedirs(out, exist_ok=True)
        for p in PARTS:
            era = 2 if p == "porch_glazing" else 1
            f = os.path.join(out, f"Chehalis_Depot_{tag}_{p}.stl")
            subprocess.run([osc, "-o", f, "-D", f'PART="{p}"', "-D", f"ERA={era}", kf], check=True,
                           stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            print("  ", tag, p)
