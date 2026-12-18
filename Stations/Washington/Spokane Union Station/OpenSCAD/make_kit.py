# Rib Side Works, 17 Dec 2026. Export Spokane Union Station kit STLs for one scale, one STL per bed-sized piece.
# usage: make_kit.py <scad> <outdir> <HO|O|G> [compressed|full] [part,part,...]
import subprocess, sys, os, shutil, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
            r"C:\Program Files (x86)\OpenSCAD\openscad.com"] if p and os.path.exists(p)), "openscad")
scad, out, sc = sys.argv[1], sys.argv[2], sys.argv[3]
mode = sys.argv[4] if len(sys.argv) > 4 else "compressed"
S = {"HO": 87, "O": 48, "G": 29}[sc]
PARTS = ["south_lo", "south_up", "north_lo", "north_up", "end_lo", "end_up", "roof", "chimney", "marquee",
         "annex_front", "annex_end", "annex_back", "annex_deck", "canopy_annex", "canopy_main", "canopy_post", "platform",
         "sign", "island_shed", "base",
         "floor2", "wr_wall", "wr_end", "wr_ceiling", "stair", "bench", "counter"]
if len(sys.argv) > 5: PARTS = sys.argv[5].split(",")
os.makedirs(out, exist_ok=True)
tag = "" if mode == "compressed" else "_full"
def run(part):
    made = []
    for k in range(1, 99):
        f = os.path.join(out, f"Spokane_Union_Station{tag}_{sc}_{part}_p{k:02d}.stl")
        r = subprocess.run([OSC, "-o", f, "-D", f"SCALE={S}", "-D", f'MODE="{mode}"', "-D", f'PART="{part}"',
                            "-D", f"SECTION={k}", scad], capture_output=True, text=True)
        if r.returncode != 0 or not os.path.exists(f) or os.path.getsize(f) < 300 or "empty" in r.stderr.lower():
            if os.path.exists(f): os.remove(f)
            break
        made.append(os.path.basename(f))
    return part, made
with cf.ThreadPoolExecutor(4) as ex:
    for part, made in ex.map(run, PARTS):
        print(part, len(made), flush=True)
