# Rib Side Works, Dec 2026. Export the Box Canyon (Ione) Pend Oreille River bridge kit STLs for one scale.
# usage: python make_kit.py <scad> <outdir> <HO|O|G>
import subprocess, sys, os, shutil, math, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]
            if p and os.path.exists(p)), "openscad")
scad, out, sc = sys.argv[1], sys.argv[2], sys.argv[3]
S = {"HO": 87, "O": 48, "G": 29}[sc]
# truss side pieces (along, in height), floor pieces, girder pieces, sway depth pieces, halves for wide parts
P = {"HO": dict(ch=(5, 1), sh=(5, 1), fch=5, fsh=5, gd=2, sw=1, half=0),
     "O":  dict(ch=(10, 2), sh=(5, 2), fch=10, fsh=5, gd=4, sw=2, half=0),
     "G":  dict(ch=(20, 3), sh=(10, 3), fch=20, fsh=10, gd=4, sw=3, half=1)}[sc]
jobs = []
def J(name, **d): jobs.append((name, d))
for part, key in (("side_ch", "ch"), ("side_sh", "sh")):
    n, nz = P[key]
    for k in range(1, n + 1):
        for z in range(1, nz + 1):
            J(f"{part}_p{k:02d}" + (f"_z{z}" if nz > 1 else ""), PART=f'"{part}"', PIECES=n, PIECE=k, ZPIECES=nz, ZPIECE=z)
halves = [1, 2] if P["half"] else [0]
def H(h): return f"_half{h}" if h else ""
for part, key in (("floor_ch", "fch"), ("floor_sh", "fsh")):
    for k in range(1, P[key] + 1):
        for h in halves: J(f"{part}_p{k:02d}" + H(h), PART=f'"{part}"', PIECES=P[key], PIECE=k, HALF=h)
for k in range(1, P["gd"] + 1):
    J(f"girder_p{k:02d}", PART='"girder"', PIECES=P["gd"], PIECE=k)
    J(f"girder_deck_p{k:02d}", PART='"girder_deck"', PIECES=P["gd"], PIECE=k)
for k in range(1, (3 if sc == "G" else 2)):
    n = 2 if sc == "G" else 1
    J("approach" + (f"_p{k:02d}" if n > 1 else ""), PART='"approach"', PIECES=n, PIECE=k)
J("abut_east", PART='"abut_e"'); J("shoe", PART='"shoe"')
DEPTH = {0: 50, 11: 19, 12: 27, 13: 33, 14: 41}
for idx, nm in [(0, "sway_ch")] + [(10 + i, f"sway_sh{i}") for i in (1, 2, 3, 4)]:
    nz = math.ceil(DEPTH[idx] * 304.8 / S / 240)
    for z in range(1, nz + 1): J(nm + (f"_z{z}" if nz > 1 else ""), PART='"sway"', IDX=idx, ZPIECES=nz, ZPIECE=z)
for h in halves:
    J("blat_ch" + H(h), PART='"blat"', IDX=1, HALF=h)
    for i in (11, 12, 13, 14, 15): J(f"blat_sh{i - 10}" + H(h), PART='"blat"', IDX=i, HALF=h)
# piers: whole if under 200 mm tall, else one file per lift (real heights 53 ft and 39 ft)
for part, real in (("pier", 53.0), ("pier_e", 39.0), ("abut_w", 27.7)):
    n = max(1, math.ceil(real * 304.8 / S / 200))
    for h in halves:
        for l in ([0] if n == 1 else range(1, n + 1)):
            J(("abut_west" if part == "abut_w" else part) + (f"_lift{l}" if l else "") + H(h), PART=f'"{part}"', LIFT=l, HALF=h)
os.makedirs(out, exist_ok=True)
def run(job):
    name, d = job
    f = os.path.join(out, f"Box_Canyon_Bridge_{sc}_{name}.stl")
    args = [OSC, "-o", f, "-D", f"SCALE={S}"] + sum([["-D", f"{k}={v}"] for k, v in d.items()], []) + [scad]
    r = subprocess.run(args, capture_output=True, text=True)
    return name, r.returncode, (r.stderr.strip().splitlines() or [""])[-1]
with cf.ThreadPoolExecutor(4) as ex:
    for name, rc, msg in ex.map(run, jobs):
        print(name, rc, "" if rc == 0 else msg, flush=True)
