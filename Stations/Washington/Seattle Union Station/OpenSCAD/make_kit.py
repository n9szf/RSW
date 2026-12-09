# Rib Side Works, 9 Dec 2026. Export Seattle Union Station kit STLs for one scale, one STL per bed-sized piece.
# usage: make_kit.py <scad> <outdir> <HO|O|G> [compressed|full] [part,part,...]
import subprocess, sys, os, shutil, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
            r"C:\Program Files (x86)\OpenSCAD\openscad.com"] if p and os.path.exists(p)), "openscad")
scad, out, sc = sys.argv[1], sys.argv[2], sys.argv[3]
mode = sys.argv[4] if len(sys.argv) > 4 else "compressed"
S = {"HO": 87, "O": 48, "G": 29}[sc]
PARTS = ["eb_front", "eb_side", "eb_back", "awning", "wing_out", "wing_in", "wing_end_n", "wing_end_s",
         "infill_s", "vault_side", "vault_end", "vault_end_n", "conc_front", "roof_wing", "roof_vault",
         "roof_low", "roof_eb", "roof_conc", "base", "flat",
         "hall_floor", "hall_wall", "hall_end_n", "hall_end_s", "hall_ceiling", "bench"]
if len(sys.argv) > 5: PARTS = sys.argv[5].split(",")     # only these parts
os.makedirs(out, exist_ok=True)
tag = "" if mode == "compressed" else "_full"
def run(part):
    made = []
    for k in range(1, 99):
        f = os.path.join(out, f"Seattle_Union_Station{tag}_{sc}_{part}_p{k:02d}.stl")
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
