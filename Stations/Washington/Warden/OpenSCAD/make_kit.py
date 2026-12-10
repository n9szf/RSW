# Make the stand-alone Warden depot kit files (rsw_depot.scad inlined) - Rib Side Works, 9 Dec 2026.
# Run from anywhere:  python3 make_kit.py
import os, re
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(HERE, "Warden_Depot.scad"), encoding="utf-8").read()
lib = open(os.path.join(HERE, "..", "..", "..", "_common", "rsw_depot.scad"), encoding="utf-8").read()
os.makedirs(os.path.join(HERE, "Kit"), exist_ok=True)
for tag, sc in (("G", 29), ("O", 48), ("HO", 87)):
    t = src.replace("include <../../../_common/rsw_depot.scad>",
                    "// ---- rsw_depot.scad (inlined so this kit file stands alone) ----\n" + lib.rstrip() +
                    "\n// ---- end rsw_depot.scad ----\n", 1)
    t = re.sub(r"^SCALE   = \d+;", f"SCALE   = {sc};", t, count=1, flags=re.M)
    name = {"G": "G SCALE KIT (1:29)", "O": "O SCALE KIT (1:48)", "HO": "HO SCALE KIT (1:87)"}[tag]
    t = t.replace("// =====================================================================\n",
                  f"// =====================================================================\n//  {name} - stand-alone, made from OpenSCAD/Warden_Depot.scad\n", 1)
    open(os.path.join(HERE, "Kit", f"Warden_Depot_{tag}.scad"), "w", encoding="utf-8", newline="\n").write(t)
    print("wrote", tag)

# Optional: export every kit part as STL for all three scales (needs openscad on PATH):  python3 make_kit.py stl
import sys, subprocess, shutil
if len(sys.argv) > 1 and sys.argv[1] == "stl":
    osc = shutil.which("openscad") or shutil.which("openscad.com") or r"C:\Program Files\OpenSCAD\openscad.com"
    parts = ["wall_track", "wall_town", "end_waiting", "end_freight", "floor", "interior", "roof", "roof_ties",
             "chimneys", "brackets", "platform", "signal", "details"]
    for tag in ("G", "O", "HO"):
        out = os.path.join(HERE, "..", "STL", tag); os.makedirs(out, exist_ok=True)
        for p in parts:
            f = os.path.join(out, f"Warden_Depot_{tag}_{p}.stl")
            subprocess.run([osc, "-D", f'PART="{p}"', "-o", f, os.path.join(HERE, "Kit", f"Warden_Depot_{tag}.scad")],
                           capture_output=True)
            print(tag, p, os.path.getsize(f) if os.path.exists(f) else "FAILED", flush=True)
