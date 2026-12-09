# Rib Side Works, 9 Dec 2026. Export Beverly bridge kit STLs for one scale. usage: make_kit.py <scad> <outdir> <HO|O|G>
import subprocess, sys, os, shutil, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]
            if p and os.path.exists(p)), "openscad")
scad, out, sc = sys.argv[1], sys.argv[2], sys.argv[3]
S = {"HO": 87, "O": 48, "G": 29}[sc]
P = {  # part: (pieces, zpieces) per scale
 "HO": dict(dt=(4,1), tt=(5,1), lat=4, dfl=4, tfl=5, lift_d=0, lift_j=0, phalf=0, fz=1),
 "O":  dict(dt=(8,1), tt=(10,2), lat=8, dfl=8, tfl=10, lift_d=0, lift_j=2, phalf=0, fz=1),
 "G":  dict(dt=(12,2), tt=(14,2), lat=12, dfl=12, tfl=14, lift_d=2, lift_j=3, phalf=1, fz=2)}[sc]
jobs = []
def J(name, **d): jobs.append((name, d))
for k in range(1, P["dt"][0] + 1):
    for z in range(1, P["dt"][1] + 1):
        J(f"dt_side_p{k:02d}" + (f"_z{z}" if P["dt"][1] > 1 else ""), PART='"dt_side"', PIECES=P["dt"][0], PIECE=k, ZPIECES=P["dt"][1], ZPIECE=z)
for k in range(1, P["tt"][0] + 1):
    for z in range(1, P["tt"][1] + 1):
        J(f"tt_side_p{k:02d}" + (f"_z{z}" if P["tt"][1] > 1 else ""), PART='"tt_side"', PIECES=P["tt"][0], PIECE=k, ZPIECES=P["tt"][1], ZPIECE=z)
for k in range(1, P["lat"] + 1): J(f"dt_lat_p{k:02d}", PART='"dt_lat"', PIECES=P["lat"], PIECE=k)
for k in range(1, P["dfl"] + 1): J(f"dt_floor_p{k:02d}", PART='"dt_floor"', PIECES=P["dfl"], PIECE=k)
for k in range(1, P["tfl"] + 1): J(f"tt_floor_p{k:02d}", PART='"tt_floor"', PIECES=P["tfl"], PIECE=k)
[J("dt_sway" + (f"_half{h}" if h else ""), PART='"dt_sway"', HALF=h) for h in ([1, 2] if sc == "G" else [0])]; J("tt_strut", PART='"tt_strut"'); J("tt_portal", PART='"tt_portal"'); J("shoe", PART='"shoe"')
for i in range(1, 5):
    for h in ([1, 2] if sc == "G" else [0]): J(f"tt_toplat_panel{i}" + (f"_half{h}" if h else ""), PART='"tt_toplat"', PANEL=i, HALF=h)
for pier, n in (("deck", P["lift_d"]), ("junction", P["lift_j"])):
    halves = [1, 2] if P["phalf"] else [0]
    for h in halves:
        for l in (range(1, n + 1) if n else [0]):
            J(f"pier_{pier}" + (f"_lift{l}" if l else "") + (f"_half{h}" if h else ""), PART='"pier"', PIER=f'"{pier}"', LIFT=l, PHALF=h)
for z in range(1, P["fz"] + 1): J("frame" + (f"_z{z}" if P["fz"] > 1 else ""), PART='"frame"', ZPIECES=P["fz"], ZPIECE=z)
os.makedirs(out, exist_ok=True)
def run(job):
    name, d = job
    f = os.path.join(out, f"Beverly_Bridge_{sc}_{name}.stl")
    args = [OSC, "-o", f, "-D", f"SCALE={S}"] + sum([["-D", f"{k}={v}"] for k, v in d.items()], []) + [scad]
    r = subprocess.run(args, capture_output=True, text=True)
    return name, r.returncode, (r.stderr.strip().splitlines() or [""])[-1]
with cf.ThreadPoolExecutor(4) as ex:
    for name, rc, msg in ex.map(run, jobs):
        print(name, rc, "" if rc == 0 else msg)
