# Rib Side Works, 9 Dec 2026. Export Seattle ticket office kit STLs for one scale, one STL per bed-sized piece.
# usage: make_kit.py <scad> <outdir> <HO|O|G> [part,part,...]
import subprocess, sys, os, shutil, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
            r"C:\Program Files (x86)\OpenSCAD\openscad.com"] if p and os.path.exists(p)), "openscad")
scad, out, sc = sys.argv[1], sys.argv[2], sys.argv[3]
S = {"HO": 87, "O": 48, "G": 29}[sc]
PARTS = ["face_long", "face_short", "wall_back", "wall_end", "floor", "sidewalk", "ceiling", "upper_long",
         "upper_short", "upper_party", "roof_cap", "counter", "ticket_case", "desk", "easel", "bench", "rack",
         "lights", "lamppost"]
if len(sys.argv) > 4: PARTS = sys.argv[4].split(",")
os.makedirs(out, exist_ok=True)
def run(part):
    made = []
    for k in range(1, 99):
        f = os.path.join(out, f"Seattle_Ticket_Office_{sc}_{part}_p{k:02d}.stl")
        r = subprocess.run([OSC, "-o", f, "-D", f"SCALE={S}", "-D", f'PART="{part}"', "-D", f"SECTION={k}", scad],
                           capture_output=True, text=True)
        if r.returncode != 0 or not os.path.exists(f) or os.path.getsize(f) < 300 or "empty" in r.stderr.lower():
            if os.path.exists(f): os.remove(f)
            break
        made.append(os.path.basename(f))
    return part, made
with cf.ThreadPoolExecutor(4) as ex:
    for part, made in ex.map(run, PARTS):
        print(part, len(made), flush=True)
