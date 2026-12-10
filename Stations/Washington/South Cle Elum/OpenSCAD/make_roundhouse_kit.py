# Make the stand-alone South Cle Elum roundhouse kit files (G, O, HO) and their STLs.
# Rib Side Works, 9 Dec 2026.  Run from anywhere:
#   python3 make_roundhouse_kit.py            -> Kit/*.scad only
#   python3 make_roundhouse_kit.py stl        -> also ../STL/<scale>/*.stl (needs OpenSCAD on the PATH or OPENSCAD=...)
#   python3 make_roundhouse_kit.py stl HO     -> one scale only
# The kit files copy the shared builder (Stations/_common/rsw_depot.scad) in, so they need no other file.
import os, re, sys, subprocess, shutil
HERE = os.path.dirname(os.path.abspath(__file__))
NAME = "South_Cle_Elum_Roundhouse"
MASTER = os.path.join(HERE, NAME + ".scad")
COMMON = os.path.normpath(os.path.join(HERE, "..", "..", "..", "_common", "rsw_depot.scad"))
SCALES = {"G": 29, "O": 48, "HO": 87}
N = 8
# (file suffix, PART, STALL) - stalls 2..7 are the same, print that one 6 times
PARTS = [("stall1_end", "kit_stall", 1), ("frame_bent_print7", "kit_frame", 1), ("stall2to7_print6", "kit_stall", 2), ("stall8_end", "kit_stall", N),
         ("floor1", "kit_floor", 1), ("floor2to7_print6", "kit_floor", 2), ("floor8", "kit_floor", N),
         ("roof1_end", "kit_roof", 1), ("roof2to7_print6", "kit_roof", 2), ("roof8_end", "kit_roof", N),
         ("roof_upper1_end", "kit_roof_upper", 1), ("roof_upper2to7_print6", "kit_roof_upper", 2), ("roof_upper8_end", "kit_roof_upper", N),
         ("leanto", "kit_leanto", 1), ("leanto_roof", "kit_leanto_roof", 1),
         ("smoke_jack_print8", "kit_jack", 1),
         ("boiler_room", "kit_boiler", 1), ("boiler_room_roof", "kit_boiler_roof", 1), ("boiler_and_stack", "kit_boiler_inside", 1),
         ("fittings", "kit_fittings", 1), ("turntable_pit", "kit_pit", 1), ("turntable_bridge", "kit_bridge", 1)]

def kit_text(code, scale):
    src = open(MASTER).read()
    lib = open(COMMON).read()
    src = src.replace("include <../../../_common/rsw_depot.scad>",
                      "// ---- shared builder rsw_depot.scad copied in (kit files stand alone) ----\n" + lib +
                      "\n// ---- end of shared builder ----")
    src = re.sub(r"^SCALE\s*=\s*\d+;", "SCALE = %d;" % scale, src, count=1, flags=re.M)
    src = re.sub(r"^RAILS\s*=\s*true;", "RAILS = false;", src, count=1, flags=re.M)
    src = src.replace("//  Rib Side Works. First shape", "//  KIT FILE, %s scale (1:%d), made from OpenSCAD/%s.scad by make_roundhouse_kit.py.\n//  Edit the master, not this file.\n//  Rib Side Works. First shape" % (code, scale, NAME), 1)
    return src

def find_openscad():
    for p in [os.environ.get("OPENSCAD"), shutil.which("openscad"), shutil.which("openscad.com"),
              r"C:\Program Files (x86)\OpenSCAD\openscad.com", r"C:\Program Files (x86)\OpenSCAD\openscad.exe",
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")

only = sys.argv[2:] if len(sys.argv) > 2 else list(SCALES)
os.makedirs(os.path.join(HERE, "Kit"), exist_ok=True)
for code, sc in SCALES.items():
    path = os.path.join(HERE, "Kit", "%s_%s.scad" % (NAME, code))
    open(path, "w", newline="\n").write(kit_text(code, sc))
    print("wrote", path)
if len(sys.argv) > 1 and sys.argv[1] == "stl":
    osc = find_openscad()
    for code in only:
        out = os.path.join(HERE, "..", "STL", code); os.makedirs(out, exist_ok=True)
        kit = os.path.join(HERE, "Kit", "%s_%s.scad" % (NAME, code))
        for suf, part, stall in PARTS:
            stl = os.path.join(out, "%s_%s_%s.stl" % (NAME, code, suf))
            r = subprocess.run([osc, "-o", stl, "-D", 'PART="%s"' % part, "-D", "STALL=%d" % stall, kit],
                               capture_output=True, text=True)
            ok = os.path.exists(stl) and os.path.getsize(stl) > 0
            pieces = [l for l in r.stderr.splitlines() if "piece(s)" in l]
            print(("ok  " if ok else "FAIL"), os.path.basename(stl), pieces[0].split('"')[1] if pieces else "", "" if ok else r.stderr[-400:])
