# Make stand-alone kit files (builder inlined) and export kit STLs for Cedar Falls depot.
import os, re, subprocess, sys, concurrent.futures as cf
SRC = sys.argv[1]; COMMON = sys.argv[2]; OUT = sys.argv[3]
s = open(SRC).read()
lib = open(COMMON).read()
s = s.replace("include <../../../_common/rsw_depot.scad>", "// ---- rsw_depot.scad (copied in so this kit file stands alone) ----\n" + lib + "\n// ---- end of rsw_depot.scad ----")
os.makedirs(os.path.join(OUT, "Kit"), exist_ok=True)
SC = {"G": 29, "O": 48, "HO": 87}
for k, v in SC.items():
    t = re.sub(r"^SCALE\s*=\s*\d+;", f"SCALE   = {v};", s, count=1, flags=re.M)
    open(os.path.join(OUT, "Kit", f"Cedar_Falls_Depot_{k}.scad"), "w").write(t)
PARTS1 = ["wall_track", "wall_town", "end_west", "end_east", "floor", "roof_main", "roof_east", "chimney",
          "platform", "shelter_track", "shelter_town", "shelter_end", "seattle_sign"]
PARTS2 = ["frt_track", "frt_town", "frt_end"]
jobs = [(k, p, 1) for k in SC for p in PARTS1] + [(k, p, 2) for k in SC for p in PARTS2]
def run(j):
    k, p, era = j
    d = os.path.join(OUT, "STL", k); os.makedirs(d, exist_ok=True)
    f = os.path.join(d, f"Cedar_Falls_Depot_{k}_{p}.stl")
    r = subprocess.run(["openscad", "-D", f'PART="{p}"', "-D", f"ERA={era}", "-o", f,
                        os.path.join(OUT, "Kit", f"Cedar_Falls_Depot_{k}.scad")], capture_output=True, text=True)
    echo = [l for l in r.stderr.splitlines() if "ECHO" in l and "piece" in l]
    err = [l for l in r.stderr.splitlines() if "ERROR" in l or "WARNING" in l]
    return f"{k} {p}: {os.path.getsize(f) if os.path.exists(f) else 'FAIL'} {echo[:1]} {err[:2]}"
with cf.ThreadPoolExecutor(4) as ex:
    for line in ex.map(run, jobs): print(line, flush=True)
