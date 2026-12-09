# Rib Side Works, 9 Dec 2026. Export the Tokul Creek trestle kit STLs for one scale and write a parts count.
# usage: python make_kit.py <Tokul_Creek_Trestle.scad> <outdir> <HO|O|G>
# Pieces wider or taller than the bed (BED mm) are cut across the width (WP) or, for feet, in height (HP).
import subprocess, sys, os, shutil, re, math, concurrent.futures as cf
OSC = next((p for p in [shutil.which("openscad.com"), shutil.which("openscad"),
            r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]
            if p and os.path.exists(p)), "openscad")
scad, out, sc = sys.argv[1], sys.argv[2], sys.argv[3]
S = {"HO": 87, "O": 48, "G": 29}[sc]
BED = 245.0
os.makedirs(out, exist_ok=True)

def osc(path, d):
    args = [OSC, "-o", path, "-D", f"SCALE={S}"] + sum([["-D", f"{k}={v}"] for k, v in d.items()], []) + [scad]
    return subprocess.run(args, capture_output=True, text=True)

def bbox(path):
    lo = [1e9] * 3; hi = [-1e9] * 3
    with open(path, "rb") as f: data = f.read()
    if data[:5] == b"solid" and b"vertex" in data[:2000]:
        for m in re.finditer(rb"vertex\s+(\S+)\s+(\S+)\s+(\S+)", data):
            v = [float(x) for x in m.groups()]
            lo = [min(a, b) for a, b in zip(lo, v)]; hi = [max(a, b) for a, b in zip(hi, v)]
    else:
        import struct
        n = struct.unpack("<I", data[80:84])[0]
        for i in range(n):
            vals = struct.unpack("<12f", data[84 + 50 * i: 84 + 50 * i + 48])[3:]
            for j in range(3):
                v = vals[3 * j: 3 * j + 3]
                lo = [min(a, b) for a, b in zip(lo, v)]; hi = [max(a, b) for a, b in zip(hi, v)]
    return [h - l for h, l in zip(hi, lo)]

# bent table from the echo
r = osc(os.path.join(out, "_probe.stl"), {"PART": '"bay"'})
bents = [l.split('"')[1].split(",") for l in r.stderr.splitlines() if 'ECHO: "BENT,' in l]
bents = [(int(b[1]), float(b[2]), float(b[4]), int(b[5])) for b in bents]   # i, s, post length, nfull
info = [l for l in r.stderr.splitlines() if "TOKUL," in l]
try: os.remove(os.path.join(out, "_probe.stl"))
except OSError: pass
NMAX = max(b[3] for b in bents)

# counts (both ends of the bridge)
cnt = {}
def add(k, n): cnt[k] = cnt.get(k, 0) + n
for i, s, L, n in bents:
    for k in range(1, n + 1):
        add("tower_top" if (i == 1 and k == 1) else f"storey{k}", 2)
    add(f"foot_bent{i:02d}", 2)
SH, BRW = 20.0, 10 / 12
for (i, s, L, n), (j, s2, L2, n2) in zip(bents, bents[1:]):
    Lm = min(L, L2); lv = [k * SH for k in range(1, max(1, int(Lm // SH)) + 1) if k * SH < Lm - 0.5]
    add("bay15" if i == 1 else "bay16", 4 * (len(lv) + 1))
add("deck15", 2); add("deck16", 2 * (len(bents) - 1)); add("girder", 1); add("girder_deck", 1); add("bulkhead", 2)

jobs = []
for k in range(1, NMAX + 1): jobs.append((f"storey{k}", {"PART": '"storey"', "STOREY": k}, "w"))
jobs.append(("tower_top", {"PART": '"tower_top"'}, "w"))
for i, s, L, n in bents: jobs.append((f"foot_bent{i:02d}", {"PART": '"foot"', "BENT": i}, "wh"))
for L in (16, 15):
    jobs.append((f"bay{L}", {"PART": '"bay"', "LEN": L}, ""))
    jobs.append((f"deck{L}", {"PART": '"deck"', "LEN": L}, ""))
    jobs.append((f"deck{L}_trail", {"PART": '"deck"', "LEN": L, "ERA": '"trail"'}, ""))
gl = 75 * 304.8 / S; gp = max(1, math.ceil(gl / BED))
for p in range(1, gp + 1):
    sfx = f"_piece{p}" if gp > 1 else ""
    jobs.append(("girder" + sfx, {"PART": '"girder"', "PIECES": gp, "PIECE": p}, ""))
    jobs.append(("girder_deck" + sfx, {"PART": '"girder_deck"', "PIECES": gp, "PIECE": p}, ""))
    jobs.append(("girder_deck_trail" + sfx, {"PART": '"girder_deck"', "PIECES": gp, "PIECE": p, "ERA": '"trail"'}, ""))
jobs.append(("bulkhead", {"PART": '"bulkhead"'}, ""))

def fname(n): return os.path.join(out, f"Tokul_Creek_Trestle_{sc}_{n}.stl")

def run(job):
    name, d, split = job
    f = fname(name)
    r = osc(f, d)
    if r.returncode != 0 or not os.path.exists(f): return [(name, "FAIL " + (r.stderr.strip().splitlines() or [""])[-1])]
    bx = bbox(f)
    if not split or (bx[0] <= BED and bx[1] <= BED): return [(name, "%.0f x %.0f mm" % (bx[0], bx[1]))]
    os.remove(f)
    hp = 2 if ("h" in split and bx[1] > BED) else 1
    wp = max(1, math.ceil(bx[0] / BED))
    res = []
    for h in range(1, hp + 1):
        for w in range(1, wp + 1):
            nm = name + (f"_part{h}" if hp > 1 else "") + (f"_w{w}" if wp > 1 else "")
            g = fname(nm); osc(g, dict(d, WP=wp, WPIECE=w, HP=hp, HPIECE=h))
            b = bbox(g) if os.path.exists(g) else [0, 0, 0]
            res.append((nm, "%.0f x %.0f mm%s" % (b[0], b[1], "  (OVER BED)" if max(b[0], b[1]) > BED else "")))
    return res

lines = [f"Tokul Creek trestle kit, {sc} (1:{S})", info[0].split('"')[1] if info else "", "",
         "Pieces needed for the whole bridge (both ends):"]
lines += [f"  {k}: {v}" for k, v in sorted(cnt.items())]
lines += ["", "STL files and their size on the bed:"]
with cf.ThreadPoolExecutor(4) as ex:
    for res in ex.map(run, jobs):
        for name, msg in res:
            print(name, msg, flush=True); lines.append(f"  {name}: {msg}")
open(os.path.join(out, f"Tokul_Creek_Trestle_{sc}_parts.txt"), "w").write("\n".join(lines) + "\n")
