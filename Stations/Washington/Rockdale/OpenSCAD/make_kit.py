# Make the Rockdale camp kit files and (with --stl) the STLs - Rib Side Works, 9 Dec 2026.
#   python3 make_kit.py            writes OpenSCAD/Kit/Rockdale_Camp_G.scad, _O.scad, _HO.scad
#   python3 make_kit.py --stl      also exports STL/<G|O|HO>/Rockdale_<building>_<scale>_<part>.stl
import os, re, sys, subprocess, shutil
from concurrent.futures import ThreadPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, "Rockdale_Camp.scad")
SCALES = (("G", 29), ("O", 48), ("HO", 87))
WALLS = ["wall_front", "wall_back", "end_left", "end_right", "roof", "base", "interior"]
PARTS = {
    "bunk_long":  WALLS + ["upper_floor", "chimney", "gallery_deck", "gallery_front", "gallery_roof"],
    "bunk_gable": WALLS + ["upper_floor", "chimney", "gallery_deck", "gallery_front", "gallery_roof"],
    "compressor": WALLS + ["stack", "monitor", "annex_wall_front", "annex_wall_back", "annex_end_left",
                           "annex_roof", "annex_base", "annex_interior"],
    "shed":       WALLS,
    "tank":       WALLS + ["upper_floor"],
}
src = open(SRC, encoding="utf-8").read()
os.makedirs(os.path.join(HERE, "Kit"), exist_ok=True)
for tag, sc in SCALES:
    t = re.sub(r"^SCALE    = \d+;", f"SCALE    = {sc};", src, count=1, flags=re.M)
    t = t.replace("// =====================================================================\n",
                  f"// =====================================================================\n//  {tag} SCALE KIT (1:{sc}) - stand-alone copy of OpenSCAD/Rockdale_Camp.scad\n", 1)
    open(os.path.join(HERE, "Kit", f"Rockdale_Camp_{tag}.scad"), "w", encoding="utf-8", newline="\n").write(t)
    print("wrote kit", tag)
if "--stl" in sys.argv:
    osc = shutil.which("openscad") or shutil.which("openscad.com") or r"C:\Program Files\OpenSCAD\openscad.com"
    jobs = []
    for tag, sc in SCALES:
        out = os.path.join(HERE, "..", "STL", tag); os.makedirs(out, exist_ok=True)
        for b, parts in PARTS.items():
            for p in parts:
                f = os.path.join(out, f"Rockdale_{b}_{tag}_{p}.stl")
                if not os.path.exists(f): jobs.append((f, sc, b, p))
    def run(j):
        f, sc, b, p = j
        r = subprocess.run([osc, "-o", f, "-D", f"SCALE={sc}", "-D", f'BLDG="{b}"', "-D", f'PART="{p}"', SRC],
                           capture_output=True, text=True)
        pieces = re.findall(r'ECHO: "[^"]*piece[^"]*"', r.stderr)
        return f"{os.path.basename(f)}: {'OK' if os.path.exists(f) else 'FAILED'} {pieces[0][7:-1] if pieces else ''}"
    with ThreadPoolExecutor(int(os.environ.get("JOBS", "4"))) as ex:
        for line in ex.map(run, jobs): print(line, flush=True)
