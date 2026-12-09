# Rib Side Works, 9 Dec 2026. Export the Hansen Creek trestle kit STLs for one scale.
# usage: python make_kit.py <scad> <outdir> <HO|O|G> [bed_mm]
# Each piece is exported whole first; if it does not fit the bed (default 245 mm) it is
# exported again in halves (bents, side panels) or in lengths (girders, decks, portal).
import subprocess, sys, os, shutil, struct, math, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]
            if p and os.path.exists(p)), "openscad")
scad, out, sc = sys.argv[1], sys.argv[2], sys.argv[3]
BED = float(sys.argv[4]) if len(sys.argv) > 4 else 245.0
S = {"HO": 87, "O": 48, "G": 29}[sc]
os.makedirs(out, exist_ok=True)

def bbox(f):
    data = open(f, "rb").read()
    xs, ys, zs = [], [], []
    if data[:5] == b"solid" and b"facet" in data[:400]:
        for ln in data.decode(errors="ignore").splitlines():
            t = ln.split()
            if t and t[0] == "vertex":
                xs.append(float(t[1])); ys.append(float(t[2])); zs.append(float(t[3]))
    else:
        n = struct.unpack("<I", data[80:84])[0]
        for i in range(n):
            v = struct.unpack("<12f", data[84 + 50 * i: 84 + 50 * i + 48])
            for j in (3, 6, 9): xs.append(v[j]); ys.append(v[j + 1]); zs.append(v[j + 2])
    if not xs: return None
    return max(xs) - min(xs), max(ys) - min(ys), max(zs) - min(zs)

def export(name, d):
    f = os.path.join(out, f"Hansen_Creek_Trestle_{sc}_{name}.stl")
    args = [OSC, "-o", f, "-D", f"SCALE={S}"] + sum([["-D", f"{k}={v}"] for k, v in d.items()], []) + [scad]
    r = subprocess.run(args, capture_output=True, text=True)
    if r.returncode != 0 or not os.path.exists(f):
        return name, None, (r.stderr.strip().splitlines() or ["?"])[-1]
    return name, bbox(f), f

def fits(b):
    x, y = b[0], b[1]
    return (x <= BED and y <= BED) or (x + y) / math.sqrt(2) <= BED     # square on, or corner to corner

def job(base, d, split):
    """split: 'half' or 'pieces'"""
    name, b, info = export(base, d)
    if b is None: return [f"{base} FAILED {info}"]
    if fits(b): return [f"{base} {b[0]:.0f} x {b[1]:.0f} x {b[2]:.0f}"]
    os.remove(info)
    res = []
    if split == "half":
        for h in (1, 2):
            n, bb, inf = export(f"{base}_half{h}", dict(d, HALF=h))
            res.append(f"{n} " + (f"{bb[0]:.0f} x {bb[1]:.0f} x {bb[2]:.0f}" + ("" if fits(bb) else " TOO BIG") if bb else f"FAILED {inf}"))
        return res
    n_p = max(2, math.ceil(max(b[:2]) / (BED - 10)))
    for k in range(1, n_p + 1):
        n, bb, inf = export(f"{base}_p{k}of{n_p}", dict(d, PIECES=n_p, PIECE=k))
        res.append(f"{n} " + (f"{bb[0]:.0f} x {bb[1]:.0f} x {bb[2]:.0f}" + ("" if fits(bb) else " TOO BIG") if bb else f"FAILED {inf}"))
    return res

jobs = []
ONLY = os.environ.get("ONLY", "")
for k in range(1, 5):
    jobs.append((f"bent_storey{k}", dict(PART='"bent"', STOREY=k), "half"))
    jobs.append((f"side_storey{k}", dict(PART='"side"', STOREY=k), "half"))
for t in range(1, 5):
    jobs.append((f"bent_bottom_tower{t}", dict(PART='"bent"', STOREY=0, TOWER=t), "half"))
    jobs.append((f"side_bottom_tower{t}", dict(PART='"side"', STOREY=0, TOWER=t), "half"))
for p in ("pedestal", "cap", "abutment", "portal", "girder_end", "girder_tower", "girder_span"):
    jobs.append((p, dict(PART=f'"{p}"'), "pieces"))
for p in ("deck_end", "deck_tower", "deck_span"):
    jobs.append((p, dict(PART=f'"{p}"', ERA='"railroad"'), "pieces"))
    jobs.append((p + "_trail", dict(PART=f'"{p}"', ERA='"trail"'), "pieces"))

if ONLY: jobs = [j for j in jobs if j[0] in ONLY.split(",")]
with cf.ThreadPoolExecutor(int(os.environ.get("JOBS", "4"))) as ex:
    for lines in ex.map(lambda j: job(*j), jobs):
        for ln in lines: print(ln, flush=True)
