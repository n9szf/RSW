# Make the stand-alone Beverly depot kit files (rsw_depot.scad inlined) - Rib Side Works, 9 Dec 2026.
# Run from anywhere:  python3 make_kit.py
import os, re
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(HERE, "Beverly_Depot.scad"), encoding="utf-8").read()
lib = open(os.path.join(HERE, "..", "..", "..", "_common", "rsw_depot.scad"), encoding="utf-8").read()
os.makedirs(os.path.join(HERE, "Kit"), exist_ok=True)
for tag, sc in (("G", 29), ("O", 48), ("HO", 87)):
    t = src.replace("include <../../../_common/rsw_depot.scad>",
                    "// ---- rsw_depot.scad (inlined so this kit file stands alone) ----\n" + lib.rstrip() +
                    "\n// ---- end rsw_depot.scad ----\n", 1)
    t = re.sub(r"^SCALE   = \d+;", f"SCALE   = {sc};", t, count=1, flags=re.M)
    name = {"G": "G SCALE KIT (1:29)", "O": "O SCALE KIT (1:48)", "HO": "HO SCALE KIT (1:87)"}[tag]
    t = t.replace("// =====================================================================\n",
                  f"// =====================================================================\n//  {name} - stand-alone, made from OpenSCAD/Beverly_Depot.scad\n", 1)
    open(os.path.join(HERE, "Kit", f"Beverly_Depot_{tag}.scad"), "w", encoding="utf-8", newline="\n").write(t)
    print("wrote", tag)
