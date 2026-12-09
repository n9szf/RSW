# Export every print piece of the Spokane River bridge EE-1406 kit (HO, O, G) with OpenSCAD.
# Rib Side Works, 9 Dec 2026.  Run:  python make_kit.py [openscad] [out_dir]
# Large parts are measured first and cut into BED x BED mm tiles (TX / TZ in the .scad).
import os, sys, subprocess, shutil, re, struct
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "Spokane_River_Bridge.scad")
OSC = sys.argv[1] if len(sys.argv) > 1 else (shutil.which("openscad.com") or shutil.which("openscad") or r"C:\Program Files\OpenSCAD\openscad.com")
OUT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, "..", "STL")
BED = 240.0
SCALES = [("HO", 87, 2), ("O", 48, 3), ("G", 29, 5)]     # name, scale, span pieces
TILED = ["endpier", "viaduct_w", "viaduct_e", "parapet_w", "parapet_e", "railing"]

def run(args, out):
    r = subprocess.run([OSC] + args + ["-o", out, SRC], capture_output=True, text=True)
    if r.returncode != 0: print("FAILED", out, r.stderr[-300:], flush=True)
    return out

def bbox(path):
    data = open(path, "rb").read()
    xs, ys = [], []
    if data[:5] == b"solid" and b"facet" in data[:400]:
        for m in re.finditer(rb"vertex\s+(\S+)\s+(\S+)\s+(\S+)", data):
            xs.append(float(m.group(1))); ys.append(float(m.group(2)))
    else:
        n = struct.unpack("<I", data[80:84])[0]
        for i in range(n):
            v = struct.unpack("<12f", data[84 + 50 * i: 84 + 50 * i + 48])
            xs += [v[3], v[6], v[9]]; ys += [v[4], v[7], v[10]]
    return min(xs), max(xs), min(ys), max(ys)

VC, VCOL, NV = 26.0, 4.0, {"w": 2, "e": 5}      # viaduct bay centres and column (ft), as in the .scad
def xcuts(part, sc, x0, x1):
    """cut positions (mm) along x: at viaduct column centres where possible, else equal."""
    k = 304.8 / sc
    if part.startswith(("viaduct", "parapet")):
        off = 3.0 if part.startswith("parapet") else 0.0
        cols = [(j * VC - VCOL / 2 + off) * k for j in range(1, NV[part[-1]] + 1)]
        mids = [((j - 0.5) * VC - VCOL / 2 + off) * k for j in range(1, NV[part[-1]] + 1)]   # crowns (G only needs them)
        cuts, start = [x0 - 0.01], x0
        while x1 - start > BED:
            c = max([c for c in cols if start + 5 < c <= start + BED] or [c for c in mids if start + 5 < c <= start + BED] or [start + BED])
            cuts.append(c); start = c
        return cuts + [x1 + 0.01]
    n = int((x1 - x0 - 0.01) // BED) + 1
    return [x0 - 0.01 + i * (x1 - x0 + 0.02) / n for i in range(n + 1)]

def main():
    jobs = []
    for name, sc, pcs in SCALES:
        d = os.path.join(OUT, name); os.makedirs(d, exist_ok=True)
        base = ["-D", f"SCALE={sc}", "-D", f"BED_X={BED}", "-D", f"BED_Y={BED}"]
        for k in range(1, pcs + 1):
            for era, tag in (("railroad", "span"), ("trail", "trail_span")):
                jobs.append((base + ["-D", 'PART="span"', "-D", f'ERA="{era}"', "-D", f"PIECES={pcs}", "-D", f"PIECE={k}"],
                             os.path.join(d, f"EE1406_{tag}_p{k:02d}_{name}.stl")))
            jobs.append((base + ["-D", 'PART="laterals"', "-D", f"PIECES={pcs}", "-D", f"PIECE={k}"],
                         os.path.join(d, f"EE1406_laterals_p{k:02d}_{name}.stl")))
        jobs.append((base + ["-D", 'PART="pier"'], os.path.join(d, f"EE1406_pier_{name}.stl")))
        for part in TILED:
            whole = os.path.join(d, f"_whole_{part}.stl")
            run(base + ["-D", f'PART="{part}"'], whole)
            x0, x1, y0, y1 = bbox(whole); os.remove(whole)
            ny = int((y1 - 0.01) // BED) + 1
            cuts = xcuts(part, sc, x0, x1)
            nx = len(cuts) - 1; by = (y1 + 0.02) / ny
            for tx in range(nx):
                for ty in range(ny):
                    tag = "" if nx * ny == 1 else (f"_t{tx + 1}" if ny == 1 else f"_t{tx + 1}{'ab'[ty]}")
                    dd = ["-D", f"BED_Y={by:.3f}", "-D", f"TZ={ty if ny > 1 else -1}"]
                    if nx > 1: dd += ["-D", f"CUT_X0={cuts[tx]:.3f}", "-D", f"CUT_X1={cuts[tx + 1]:.3f}"]
                    jobs.append((base + ["-D", f'PART="{part}"'] + ([] if nx * ny == 1 else dd),
                                 os.path.join(d, f"EE1406_{part}{tag}_{name}.stl")))
    with ThreadPoolExecutor(max_workers=os.cpu_count() or 2) as ex:
        for out in ex.map(lambda j: run(*j), jobs): print(os.path.basename(out), flush=True)

if __name__ == "__main__":
    main()
