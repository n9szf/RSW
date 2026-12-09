# Rib Side Works, 9 Dec 2026. Export Lind viaduct kit STLs for one scale, splitting each part
# until every piece fits a 250 mm bed.  usage: make_kit.py <scad> <outdir> <HO|O|G> [full]
import subprocess, sys, os, shutil, math, struct, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]
            if p and os.path.exists(p)), "openscad")
scad, out, sc = sys.argv[1], sys.argv[2], sys.argv[3]
FULL = len(sys.argv) > 4 and sys.argv[4] == "full"
S = {"HO": 87, "O": 48, "G": 29}[sc]
BED = 245.0
os.makedirs(out, exist_ok=True)

def bbox(f):
    with open(f, "rb") as fh: data = fh.read()
    lo, hi = [1e9] * 3, [-1e9] * 3
    if data[:5] == b"solid" and b"facet" in data[:400]:
        for line in data.decode("ascii", "ignore").splitlines():
            t = line.split()
            if t and t[0] == "vertex":
                v = [float(x) for x in t[1:4]]
                lo = [min(a, b) for a, b in zip(lo, v)]; hi = [max(a, b) for a, b in zip(hi, v)]
    else:
        n = struct.unpack("<I", data[80:84])[0]
        for i in range(n):
            vals = struct.unpack("<12f", data[84 + 50 * i: 84 + 50 * i + 48])
            for k in range(3):
                v = vals[3 + 3 * k: 6 + 3 * k]
                lo = [min(a, b) for a, b in zip(lo, v)]; hi = [max(a, b) for a, b in zip(hi, v)]
    return [h - l for h, l in zip(hi, lo)]

def export(name, d):
    f = os.path.join(out, f"Lind_Viaduct_{sc}_{name}.stl")
    args = [OSC, "-o", f, "-D", f"SCALE={S}"] + sum([["-D", f"{k}={v}"] for k, v in d.items()], []) + [scad]
    r = subprocess.run(args, capture_output=True, text=True)
    if "empty" in (r.stderr or "").lower() and (not os.path.exists(f) or os.path.getsize(f) < 300):
        if os.path.exists(f): os.remove(f)
        return name, [0, 0, 0], "empty"          # nothing in this cell of the grid: no file
    if r.returncode != 0 or not os.path.exists(f): return name, None, (r.stderr.strip().splitlines() or [""])[-1]
    return name, bbox(f), ""

def fits(b, upright=False):
    return b is not None and b[0] <= BED and b[1] <= BED and (b[2] <= BED if upright else True)

def nst(g, rail_h=70):
    cap = rail_h - 0.5 - 8 / 12 - 7 - 0.5
    return max(1, math.ceil((cap - g - 5) / 22))
GROUND = {5: 0, 4: 6, 3: 16, 2: 26, 1: 36}
towers = [5, 4, 3, 2, 1] if FULL else [5]

# each family: list of candidate split plans; each plan = list of (name, defs). The first plan
# whose pieces all fit the bed is kept (the others' files are deleted).
fam = []
def plans_x(base, part, extra={}, maxp=6):
    return [[(base + (f"_p{k}" if n > 1 else ""), dict(PART=f'"{part}"', PIECES=n, PIECE=k, **extra)) for k in range(1, n + 1)]
            for n in range(1, maxp + 1)]
def plans_z(base, part, halves=(0, 1), maxz=6):
    pl = []
    for h in halves:
        for n in range(1, maxz + 1):
            pl.append([(base + (f"_z{k}" if n > 1 else "") + (f"_half{hh}" if hh else ""),
                        dict(PART=f'"{part}"', ZPIECES=n, ZPIECE=k, HALF=hh))
                       for k in range(1, n + 1) for hh in ([1, 2] if h else [0])])
    return sorted(pl, key=len)
fam.append(("pier", plans_z("pier", "pier"), True))
fam.append(("arc_tower", plans_z("arc_tower", "arc_tower"), True))
fam.append(("arc_wall", sorted([[(f"arc_wall" + (f"_p{i}" if p > 1 else "") + (f"_z{j}" if z > 1 else ""),
            dict(PART='"arc_wall"', PIECES=p, PIECE=i, ZPIECES=z, ZPIECE=j)) for i in range(1, p + 1) for j in range(1, z + 1)]
            for p in range(1, 6) for z in range(1, 6)], key=len), False))
fam.append(("arc_deck", plans_x("arc_deck", "arc_deck"), False))
for g in ("span", "arc", "np"):
    fam.append((f"girder_{g}", plans_x(f"girder_{g}", f"girder_{g}"), False))
    fam.append((f"deck_{g}", plans_x(f"deck_{g}", f"deck_{g}"), False))
fam.append(("pedestal", [[("pedestal", dict(PART='"pedestal"'))]], False))
fam.append(("cap", [[("cap", dict(PART='"cap"'))]], False))
for t in towers:
    n = nst(GROUND[t])
    pl = [[(f"T{t}_bent", dict(PART='"bent"', TOWER=t))]]
    pl.append([(f"T{t}_bent_storey{k}", dict(PART='"bent"', TOWER=t, STOREY=k)) for k in range(1, n + 1)])
    pl.append([(f"T{t}_bent_storey{k}_half{h}", dict(PART='"bent"', TOWER=t, STOREY=k, HALF=h)) for k in range(1, n + 1) for h in (1, 2)])
    fam.append((f"T{t}_bent", pl, False))
    pl = [[(f"T{t}_side" + (f"_storey{k}" if st else "") + (f"_p{i}" if p > 1 else ""),
            dict(PART='"side"', TOWER=t, STOREY=k, PIECES=p, PIECE=i)) for k in (range(1, n + 1) if st else [0]) for i in range(1, p + 1)]
          for st in (0, 1) for p in range(1, 6)]
    fam.append((f"T{t}_side", sorted(pl, key=len), False))
if FULL: fam.append(("abut_w", plans_x("abut_w", "abut_w", maxp=1), False))

report = []
def do_family(item):
    key, plans, upright = item
    for plan in plans:
        # test the first (largest) piece only, then the rest
        name, b, err = export(*plan[0])
        if not fits(b, upright):
            if b is not None and os.path.exists(os.path.join(out, f"Lind_Viaduct_{sc}_{name}.stl")): os.remove(os.path.join(out, f"Lind_Viaduct_{sc}_{name}.stl"))
            continue
        res = [(name, b)]
        ok = True
        for nm, d in plan[1:]:
            nm, bb, err = export(nm, d)
            res.append((nm, bb))
            if not fits(bb, upright): ok = False
        if ok: return key, res
        for nm, bb in res:
            f = os.path.join(out, f"Lind_Viaduct_{sc}_{nm}.stl")
            if os.path.exists(f): os.remove(f)
    return key, [("NO FIT", None)]
with cf.ThreadPoolExecutor(max(2, (os.cpu_count() or 2))) as ex:
    for key, res in ex.map(do_family, fam):
        for nm, b in res:
            if b == [0, 0, 0]: continue
            print(f"{nm:34s} " + ("x".join(f"{v:.0f}" for v in b) + " mm" if b else "FAILED"), flush=True)
