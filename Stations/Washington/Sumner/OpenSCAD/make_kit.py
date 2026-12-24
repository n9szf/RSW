# Make the stand-alone Sumner kit files (rsw_depot.scad inlined) and every STL - Rib Side Works, Dec 2026.
# Run:  python3 make_kit.py [stl]     (needs openscad on the PATH; "stl" also renders the STLs)
import os, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__))
lib = open(os.path.join(HERE, "..", "..", "..", "_common", "rsw_depot.scad"), encoding="utf-8").read()
NAMES = {"G": "G SCALE KIT (1:29)", "O": "O SCALE KIT (1:48)", "HO": "HO SCALE KIT (1:87)"}
SC = {"G": 29, "O": 48, "HO": 87}
DEPOT = ["wall_track", "wall_town", "end_freight", "end_waiting", "bay", "floor", "roof", "chimney", "stovepipe",
         "platform", "dock", "interior"]
YARD = ["tank_staves", "tank_roof", "tank_tower", "tank_deck", "tank_spout",
        "th_walls", "th_roof", "th_floor", "th_interior", "sh_walls", "sh_roof"]
os.makedirs(os.path.join(HERE, "Kit"), exist_ok=True)
def kitfile(src, tag):
    t = open(os.path.join(HERE, src), encoding="utf-8").read()
    t = t.replace("include <../../../_common/rsw_depot.scad>",
                  "// ---- rsw_depot.scad (inlined so this kit file stands alone) ----\n" + lib.rstrip() +
                  "\n// ---- end rsw_depot.scad ----\n", 1)
    t = re.sub(r"^SCALE(\s*)= \d+;", lambda m: f"SCALE{m.group(1)}= {SC[tag]};", t, count=1, flags=re.M)
    t = t.replace("// =====================================================================\n",
                  f"// =====================================================================\n//  {NAMES[tag]} - stand-alone, made from OpenSCAD/{src}\n", 1)
    out = os.path.join(HERE, "Kit", src.replace(".scad", f"_{tag}.scad"))
    open(out, "w", encoding="utf-8", newline="\n").write(t)
    return out
jobs = []
for tag in ("G", "O", "HO"):
    d, y = kitfile("Sumner_Depot.scad", tag), kitfile("Sumner_Yard.scad", tag)
    sd = os.path.join(HERE, "..", "STL", tag); os.makedirs(sd, exist_ok=True)
    jobs += [(d, os.path.join(sd, f"Sumner_Depot_{tag}_{p}.stl"), p) for p in DEPOT]
    jobs += [(y, os.path.join(sd, f"Sumner_Yard_{tag}_{p}.stl"), p) for p in YARD]
    print("wrote kit files", tag)
def run(j):
    src, out, p = j
    exe = ["openscad"] if os.name == "nt" else ["xvfb-run", "-a", "openscad"]
    r = subprocess.run(exe + ["-o", out, "-D", f'PART="{p}"', src], capture_output=True, text=True)
    ok = os.path.exists(out) and os.path.getsize(out) > 200
    return f"{os.path.basename(out)} {'OK' if ok else 'FAILED'} {os.path.getsize(out) if ok else ''}" + ("" if ok else "\n" + r.stderr[-400:])
if len(sys.argv) > 1 and sys.argv[1] == "stl":
    with ThreadPoolExecutor(max_workers=4) as ex:
        for line in ex.map(run, jobs): print(line, flush=True)
