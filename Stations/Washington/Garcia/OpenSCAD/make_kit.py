# Make the stand-alone Garcia kit files (rsw_depot.scad inlined) - Rib Side Works, 24 Dec 2026.
# Run from anywhere:  python3 make_kit.py
import os, re
HERE = os.path.dirname(os.path.abspath(__file__))
lib = open(os.path.join(HERE, "..", "..", "..", "_common", "rsw_depot.scad"), encoding="utf-8").read()
os.makedirs(os.path.join(HERE, "Kit"), exist_ok=True)
NAMES = {"G": "G SCALE KIT (1:29)", "O": "O SCALE KIT (1:48)", "HO": "HO SCALE KIT (1:87)"}
for base in ("Garcia_Depot", "Garcia_Water_Tank"):
    src = open(os.path.join(HERE, base + ".scad"), encoding="utf-8").read()
    for tag, sc in (("G", 29), ("O", 48), ("HO", 87)):
        t = src.replace("include <../../../_common/rsw_depot.scad>",
                        "// ---- rsw_depot.scad (inlined so this kit file stands alone) ----\n" + lib.rstrip() +
                        "\n// ---- end rsw_depot.scad ----\n", 1)
        t, n = re.subn(r"^SCALE *= *\d+;", f"SCALE   = {sc};", t, count=1, flags=re.M)
        assert n == 1, base
        t = t.replace("// =====================================================================\n",
                      f"// =====================================================================\n//  {NAMES[tag]} - stand-alone, made from OpenSCAD/{base}.scad\n", 1)
        open(os.path.join(HERE, "Kit", f"{base}_{tag}.scad"), "w", encoding="utf-8", newline="\n").write(t)
        print("wrote", base, tag)
