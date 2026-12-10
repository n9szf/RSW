# Rib Side Works, 9 Dec 2026. Export the Puyallup River bridge FF-276 kit STLs (HO, O, G).
# usage: python make_kit.py [scad] [STL root] [scales...]   defaults: Puyallup_River_Bridge.scad ..\STL HO O G
import subprocess, sys, os, shutil, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]
            if p and os.path.exists(p)), "openscad")
here = os.path.dirname(os.path.abspath(__file__))
scad = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, "Puyallup_River_Bridge.scad")
root = sys.argv[2] if len(sys.argv) > 2 else os.path.join(here, "..", "STL")
scales = sys.argv[3:] or ["HO", "O", "G"]
CFG = {"HO": (87, 3, 0), "O": (48, 5, 0), "G": (29, 10, 1)}   # scale, pieces, halves
def jobs(sc):
    S, PC, HV = CFG[sc]; J = []
    def one(name, part, pieces=1, piece=1, half=0, era="covered", end=0):
        J.append((sc, name, dict(SCALE=S, PART=f'"{part}"', PIECES=pieces, PIECE=piece, HALF=half, ERA=f'"{era}"', END=end)))
    for k in range(1, PC + 1):
        p = f"p{k:02d}"
        for h in ([1, 2] if HV else [0]):
            sfx = {0: "", 1: "_lower", 2: "_upper"}[h]
            one(f"truss_side_{p}{sfx}", "truss_side", PC, k, h)
            one(f"wall_{p}{sfx}", "wall", PC, k, h)
        one(f"top_lateral_{p}", "top_lateral", PC, k)
        one(f"open_top_lateral_{p}", "top_lateral", PC, k, era="open")
        one(f"floor_{p}", "floor", PC, k)
        one(f"roof_{p}", "roof", PC, k)
    for e, en in ((0, "west"), (1, "east")):
        for h in ([1, 2] if HV else [0]):
            one(f"end_{en}" + {0: "", 1: "_lower", 2: "_upper"}[h], "end", half=h, end=e)
    one("open_portal", "portal", era="open"); one("bent", "bent"); one("pier", "pier"); one("span", "span")
    return J
def run(j):
    sc, name, d = j
    out = os.path.join(root, sc); os.makedirs(out, exist_ok=True)
    f = os.path.join(out, f"Puyallup_{name}_{sc}.stl")
    args = [OSC, "-o", f] + sum([["-D", f"{k}={v}"] for k, v in d.items()], []) + [scad]
    r = subprocess.run(args, capture_output=True, text=True)
    return f"{sc} {name} {'ok' if r.returncode == 0 else 'FAILED ' + (r.stderr.strip().splitlines() or [''])[-1]}"
with cf.ThreadPoolExecutor(os.cpu_count() or 4) as ex:
    for line in ex.map(run, [j for sc in scales for j in jobs(sc)]): print(line, flush=True)
