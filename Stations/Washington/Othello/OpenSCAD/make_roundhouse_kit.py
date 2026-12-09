# Make the stand-alone Othello roundhouse kit files (G, O, HO) and their STLs.
# Rib Side Works, 9 Dec 2026.  Run from anywhere:
#   python3 make_roundhouse_kit.py            -> Kit/*.scad only
#   python3 make_roundhouse_kit.py stl        -> also STL/<scale>/*.stl (needs OpenSCAD on the PATH or OPENSCAD=...)
# The kit files copy the shared builder (Stations/_common/rsw_depot.scad) in, so they need no other file.
import os, re, sys, subprocess, shutil
HERE = os.path.dirname(os.path.abspath(__file__))
MASTER = os.path.join(HERE, "Othello_Roundhouse.scad")
COMMON = os.path.normpath(os.path.join(HERE, "..", "..", "..", "_common", "rsw_depot.scad"))
SCALES = {"G": 29, "O": 48, "HO": 87}
# (file suffix, PART, STALL)  - stalls 2..9 are the same, print that one 8 times
N = 10
PARTS = [("stall1_end", "kit_stall", 1), ("stall2to9_print8", "kit_stall", 2), ("stall10_end", "kit_stall", N),
         ("roof1_end", "kit_roof", 1), ("roof2to9_print8", "kit_roof", 2), ("roof10_end", "kit_roof", N),
         ("annex", "kit_annex", 1), ("annex_roof", "kit_annex_roof", 1),
         ("pit", "kit_pit", 1), ("bridge", "kit_bridge", 1),
         ("sand_frame", "kit_sand_frame", 1), ("sand_bin", "kit_sand_bin", 1), ("sand_elevator", "kit_sand_elevator", 1),
         ("sand_house", "kit_sand_house", 1), ("sand_house_roof", "kit_sand_house_roof", 1)]

def kit_text(code, scale):
    src = open(MASTER).read()
    lib = open(COMMON).read()
    src = src.replace("include <../../../_common/rsw_depot.scad>",
                      "// ---- shared builder rsw_depot.scad copied in (kit files stand alone) ----\n" + lib +
                      "\n// ---- end of shared builder ----")
    src = re.sub(r"^SCALE\s*=\s*\d+;", "SCALE   = %d;" % scale, src, count=1, flags=re.M)
    src = src.replace("//  Rib Side Works, 9 Dec 2026.", "//  KIT FILE, %s scale (1:%d), made from OpenSCAD/Othello_Roundhouse.scad by make_roundhouse_kit.py.\n//  Edit the master, not this file.\n//  Rib Side Works, 9 Dec 2026." % (code, scale), 1)
    return src

def find_openscad():
    for p in [os.environ.get("OPENSCAD"), shutil.which("openscad"), shutil.which("openscad.com"),
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")

os.makedirs(os.path.join(HERE, "Kit"), exist_ok=True)
for code, sc in SCALES.items():
    path = os.path.join(HERE, "Kit", "Othello_Roundhouse_%s.scad" % code)
    open(path, "w", newline="\n").write(kit_text(code, sc))
    print("wrote", path)
if len(sys.argv) > 1 and sys.argv[1] == "stl":
    osc = find_openscad()
    for code in SCALES:
        out = os.path.join(HERE, "..", "STL", code); os.makedirs(out, exist_ok=True)
        kit = os.path.join(HERE, "Kit", "Othello_Roundhouse_%s.scad" % code)
        for suf, part, stall in PARTS:
            stl = os.path.join(out, "Othello_Roundhouse_%s_%s.stl" % (code, suf))
            r = subprocess.run([osc, "-o", stl, "-D", 'PART="%s"' % part, "-D", "STALL=%d" % stall, kit],
                               capture_output=True, text=True)
            ok = os.path.exists(stl) and os.path.getsize(stl) > 0
            print(("ok  " if ok else "FAIL"), os.path.basename(stl), "" if ok else r.stderr[-400:])
