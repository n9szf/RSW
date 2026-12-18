# Review renders of Spokane Union Station (UP / Milwaukee Road, 1914-1972) (Rib Side Works, 17 Dec 2026).
# Made from render_seattle_union_station.py; kept separate so the two can change on their own.
# Run:  blender -b -P render_spokane_union_station.py -- <Spokane_Union_Station.scad> <out_dir> [samples] [compressed|full] [outside|interior|cutaway]
#   interior: cameras in the second-floor waiting room; cutaway: roof, attic and waiting-room ceiling off (CUT=1).
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87, PART "all"), scales back to
#   full size in metres and renders 1920x1080 stills. A picture newer than the .scad file is skipped,
#   so a stopped run carries on.
import bpy, sys, os, math, shutil, subprocess
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
SRC, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
MODE = argv[3] if len(argv) > 3 else "compressed"
VARIANT = argv[4] if len(argv) > 4 else "outside"
SCALE = 87.0
FT = 0.3048
os.makedirs(OUT, exist_ok=True)
def find_openscad():
    for p in [shutil.which("openscad.com"), shutil.which("openscad"),
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
              r"C:\Program Files (x86)\OpenSCAD\openscad.com", r"C:\Program Files (x86)\OpenSCAD\openscad.exe"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")
OSC = find_openscad()

# paint name -> (colour, roughness, metallic). Colours follow COL in the .scad file (estimates).
PAINT = {
    "brick": ("#8A3B2B", 0.85, 0), "stone": ("#D8CFBA", 0.6, 0), "roof": ("#4E5E4C", 0.7, 0),
    "glass": ("#2E3E46", 0.05, 0), "sash": ("#3A3328", 0.45, 0), "doors": ("#3A2A1E", 0.5, 0),
    "marquee": ("#2E3A33", 0.5, 0.3), "base": ("#8E8A80", 0.9, 0), "walk": ("#A9A59B", 0.9, 0),
    "deck": ("#77736B", 0.9, 0), "canopy": ("#4A4640", 0.7, 0), "post": ("#3C3A36", 0.5, 0.3),
    "sign": ("#EDE7D6", 0.5, 0), "letters": ("#7A1E1A", 0.5, 0), "plaster": ("#C9C3A8", 0.7, 0),
    "wainscot": ("#4A3828", 0.35, 0), "floor": ("#D8D2C4", 0.25, 0), "floorband": ("#5A5248", 0.3, 0),
    "oak": ("#9A6A34", 0.45, 0), "brass": ("#B39250", 0.35, 0.8),
}
C = MODE == "full"
L, D, PW, AL = (190.0, 78.0, 30.0, 34.0) if C else (130.0, 60.0, 24.0, 24.0)
TAG = "" if MODE == "compressed" else " full size"
TL = 20.0; WRC = 46.0; WRD = 46.0 if C else 38.0
HX0, HX1 = PW, L - PW                      # waiting room inside faces (see the .scad)
HY0, HY1 = 1.8, WRD
SPR = WRC - TL; HCX = (HX0 + HX1) / 2; HYM = (HY0 + HY1) / 2
TY = D + 22        # first station track on the elevated deck, north of the house platform
# (name, camera ft, target ft, lens). x = 0 west end, x grows east along Trent; y = 0 the Trent front, y grows north to the tracks.
SHOTS = {"outside": [
    ("1915 postcard view - Trent Ave from the southwest", (-95, -150, 70), (L * 0.55, 30, 32), 30),
    ("Trent Ave front", (L / 2, -190, 22), (L / 2, 20, 38), 35),
    ("Union Station sign and express annex from the southeast", (L + 120, -110, 26), (L * 0.75, 30, 30), 30),
    ("Track side from the elevated tracks", (L + 60, D + 95, TL + 22), (L * 0.4, D, 36), 30),
    ("Bird's eye from the northwest", (-150, D + 170, 220), (L / 2, D / 2, 20), 32),
],
  "interior": [
    ("Waiting room looking east", (HX0 + 6, HYM, TL + 6), (HX1, HYM, TL + 14), 16),
    ("Waiting room arched windows", (HCX - 6, HY1 - 3, TL + 6), (HCX + 4, HY0, TL + 16), 16),
    ("Stair from the lobby", (HCX - 8, 12, 6), (HCX, HY1 - 8, 16), 16),
  ],
  "cutaway": [
    ("Cutaway - waiting room from above the southeast", (L + 70, -80, 160), (HCX, HYM, TL), 30),
    ("Cutaway - from above the tracks", (HCX - 20, D + 120, 150), (HCX, HYM, TL), 32),
  ]}[VARIANT]
EXTRA = ["-D", "CUT=1"] if VARIANT == "cutaway" else []

def hexcol(h):
    h = h.lstrip("#"); c = [int(h[i:i + 2], 16) / 255 for i in (0, 2, 4)]
    return [x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in c] + [1.0]

def mat(name, col, rough, metal=0.0):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = hexcol(col)
    b.inputs["Roughness"].default_value = rough; b.inputs["Metallic"].default_value = metal
    if name == "glass":
        for k in ("Transmission Weight", "Transmission"):
            if k in b.inputs: b.inputs[k].default_value = 1.0; break
    return m

def slab(name, x0, y0, x1, y1, z0, z1, m):
    bpy.ops.mesh.primitive_cube_add(); o = bpy.context.object; o.name = name
    o.location = ((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2)
    o.scale = ((x1 - x0) / 2, (y1 - y0) / 2, (z1 - z0) / 2)
    o.data.materials.append(m); return o

def aim(obj, target):
    d = Vector(target) - obj.location; obj.rotation_euler = d.to_track_quat("-Z", "Y").to_euler()

SRC_T = os.path.getmtime(SRC)       # a picture or STL older than the .scad file is made again
def fresh(f): return os.path.exists(f) and os.path.getmtime(f) > SRC_T
todo = [s for s in SHOTS if not fresh(os.path.join(OUT, f"Spokane Union Station{TAG} - {s[0]}.png"))]
if not todo: sys.exit(0)
stl_dir = os.path.join(OUT, "_stl_" + MODE + ("_cut" if VARIANT == "cutaway" else "")); os.makedirs(stl_dir, exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
s = 0.001 * SCALE
for p, (col, rough, metal) in PAINT.items():
    stl = os.path.join(stl_dir, p + ".stl")
    if not fresh(stl):
        r = subprocess.run([OSC, "-D", f'PAINT="{p}"', "-D", f"SCALE={SCALE}", "-D", 'PART="all"', "-D", f'MODE="{MODE}"'] + EXTRA + ["-o", stl, SRC],
                           capture_output=True, text=True)
        if r.returncode != 0 and "empty" not in (r.stderr or "").lower(): print(p, r.stderr[-400:], flush=True)
    if not os.path.exists(stl) or os.path.getsize(stl) < 200: continue
    bpy.ops.wm.stl_import(filepath=stl)
    o = bpy.context.selected_objects[0]; o.name = p
    o.scale = (s, s, s); o.data.materials.append(mat(p, col, rough, metal))
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    bpy.ops.object.shade_flat()

grass = mat("ground", "#6B6550", 0.95); ballast = mat("ballast", "#77736B", 1.0)
tie = mat("tie", "#4A3A2C", 0.9); rail = mat("rail", "#5A4A40", 0.5, 0.6)
slab("ground", -400, -400, 400, 400, -0.30, -0.02, grass)
slab("ballast", -400, TY - 1.8, 400, TY + 1.8, TL - 1.2, TL + 0.05, ballast)
slab("fill", -400, D + 16, 400, D + 40, -0.3, TL - 1.2, mat("fillc", "#8E8A80", 0.9))
slab("ballast2", -400, TY + 14 - 1.8, 400, TY + 14 + 1.8, TL - 1.2, TL + 0.05, ballast)
bpy.ops.mesh.primitive_cube_add(); t = bpy.context.object; t.name = "ties"
t.location = (-399, TY, TL + 0.12); t.scale = (0.11, 1.3, 0.09); t.data.materials.append(tie)
a = t.modifiers.new("arr", "ARRAY"); a.count = 1290; a.use_relative_offset = False; a.use_constant_offset = True
a.constant_offset_displace = (0.62, 0, 0)
for ty in (TY, TY + 14):
    for gg in (-0.7175, 0.7175): slab("rail", -400, ty + gg - 0.04, 400, ty + gg + 0.04, TL + 0.21, TL + 0.37, rail)
w = bpy.data.worlds.new("sky"); sc.world = w; w.use_nodes = True
sky = w.node_tree.nodes.new("ShaderNodeTexSky")
for st in ("NISHITA", "MULTIPLE_SCATTERING", "SINGLE_SCATTERING"):
    try: sky.sky_type = st; break
    except Exception: pass
sky.sun_disc = False; sky.sun_elevation = math.radians(38)
bg = w.node_tree.nodes["Background"]; bg.inputs["Strength"].default_value = 0.35
w.node_tree.links.new(sky.outputs[0], bg.inputs[0])
bpy.ops.object.light_add(type="SUN"); sun = bpy.context.object
sun.data.energy = 3.2; sun.data.angle = math.radians(1.5); sun.data.color = (1.0, 0.95, 0.86)

bpy.ops.object.camera_add(); cam = bpy.context.object; sc.camera = cam
sc.render.engine = "CYCLES"; sc.cycles.samples = SAMPLES; sc.cycles.device = "CPU"
try:
    pr = bpy.context.preferences.addons["cycles"].preferences
    for kind in ("OPTIX", "CUDA"):
        try:
            pr.compute_device_type = kind; pr.get_devices()
            if any(d.type == kind for d in pr.devices):
                for d in pr.devices: d.use = d.type == kind
                sc.cycles.device = "GPU"; print("GPU:", kind, flush=True); break
        except Exception: pass
except Exception as e: print("no GPU:", e)
sc.cycles.use_denoising = True
sc.render.resolution_x, sc.render.resolution_y = 1920, 1080
vt = [i.identifier for i in sc.view_settings.bl_rna.properties["view_transform"].enum_items]
sc.view_settings.view_transform = "AgX" if "AgX" in vt else "Filmic"
sc.view_settings.exposure = -1.0 if VARIANT != "interior" else -1.1
if VARIANT == "interior":      # more contrast inside (the cream hall washed out with the base look)
    for lk in ("AgX - Medium High Contrast", "AgX - High Contrast", "Medium High Contrast", "High Contrast"):
        try: sc.view_settings.look = lk; break
        except Exception: pass
if VARIANT != "outside":     # soft light inside the Great Hall (the skylights alone leave it dark)
    area = (HX1 - HX0) * (HY1 - HY0) * FT * FT
    for z, rx, pw in ((SPR - 4, 0, 5), (2.0, math.pi, 1.5)):
        bpy.ops.object.light_add(type="AREA"); lt = bpy.context.object
        lt.data.shape = "RECTANGLE"; lt.data.size = (HX1 - HX0 - 4) * FT; lt.data.size_y = (HY1 - HY0 - 4) * FT
        lt.location = (HCX * FT, HYM * FT, (TL + z) * FT); lt.rotation_euler = (rx, 0, 0)
        lt.data.energy = area * pw; lt.data.color = (1.0, 0.93, 0.82)

for name, c, tgt, lens in todo:
    cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 2000
    el = math.radians(36)   # sun over the camera's shoulder
    az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(35)
    sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
    sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
    sc.render.filepath = os.path.join(OUT, f"Spokane Union Station{TAG} - {name}.png")
    bpy.ops.render.render(write_still=True)
    print("DONE", name, flush=True)
