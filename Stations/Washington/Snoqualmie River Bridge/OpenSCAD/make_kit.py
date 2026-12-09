# Rib Side Works, 9 Dec 2026. Export Snoqualmie River bridge FF-836 kit STLs for one scale.
# usage: python make_kit.py <scad> <outdir> <HO|O|G> [ERA]   (ERA default 1928; "trail" adds the trail deck + railing)
import subprocess, sys, os, shutil, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]
            if p and os.path.exists(p)), "openscad")
scad, out, sc = sys.argv[1], sys.argv[2], sys.argv[3]
era = sys.argv[4] if len(sys.argv) > 4 else "1928"
S = {"HO": 87, "O": 48, "G": 29}[sc]
P = {"HO": dict(side=(4, 1), floor=4, half=0, rail=4),
     "O":  dict(side=(8, 1), floor=8, half=0, rail=8),
     "G":  dict(side=(8, 2), floor=8, half=1, rail=8)}[sc]
jobs = []
def J(name, **d): jobs.append((name, d))
for k in range(1, P["side"][0] + 1):
    for z in range(1, P["side"][1] + 1):
        J(f"side_p{k:02d}" + (f"_z{z}" if P["side"][1] > 1 else ""), PART='"side"', PIECES=P["side"][0], PIECE=k, ZPIECES=P["side"][1], ZPIECE=z)
for k in range(1, P["floor"] + 1): J(f"floor_p{k:02d}", PART='"floor"', PIECES=P["floor"], PIECE=k)
J("portal", PART='"portal"'); J("strut", PART='"strut"'); J("shoe", PART='"shoe"')
J("bent", PART='"bent"'); J("approach", PART='"approach"')
for h in ([1, 2] if P["half"] else [0]): J("toplat" + (f"_half{h}" if h else ""), PART='"toplat"', HALF=h)
lifts = 0   # the pier is under 200 mm tall in every scale
for h in ([1, 2] if P["half"] else [0]):
    for l in (range(1, lifts + 1) if lifts else [0]):
        J("pier" + (f"_lift{l}" if l else "") + (f"_half{h}" if h else ""), PART='"pier"', LIFT=l, PHALF=h)
if era == "trail":
    for k in range(1, P["rail"] + 1): J(f"railing_p{k:02d}", PART='"railing"', PIECES=P["rail"], PIECE=k)
os.makedirs(out, exist_ok=True)
def run(job):
    name, d = job
    f = os.path.join(out, f"Snoqualmie_Bridge_{sc}_{name}" + ("_trail" if era == "trail" else "") + ".stl")
    args = [OSC, "-o", f, "-D", f"SCALE={S}", "-D", f'ERA="{era}"'] + sum([["-D", f"{k}={v}"] for k, v in d.items()], []) + [scad]
    r = subprocess.run(args, capture_output=True, text=True)
    return name, r.returncode, (r.stderr.strip().splitlines() or [""])[-1]
with cf.ThreadPoolExecutor(4) as ex:
    for name, rc, msg in ex.map(run, jobs):
        print(name, rc, "" if rc == 0 else msg)
