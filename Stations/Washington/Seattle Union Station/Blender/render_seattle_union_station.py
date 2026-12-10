# Review renders of Seattle Union Station (Oregon & Washington Station), Milwaukee Road era (Rib Side Works, 9 Dec 2026).
# Made from render_tacoma_depot.py; kept separate so the two can change on their own.
# Run:  blender -b -P render_seattle_union_station.py -- <Seattle_Union_Station.scad> <out_dir> [samples] [compressed|full] [outside|interior|cutaway]
#   interior: cameras inside the Great Hall; cutaway: vault roof and hall ceiling lifted off (ROOF=false CEIL=false).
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
    "brick": ("#7E3427", 0.85, 0), "stone": ("#DAD3C2", 0.6, 0), "granite": ("#9C9A93", 0.7, 0),
    "tile": ("#9A4530", 0.75, 0), "vroof": ("#3B3F44", 0.6, 0.2), "glass": ("#2E3E46", 0.05, 0),
    "sash": ("#2F4B3B", 0.45, 0), "doors": ("#3A2A1E", 0.5, 0), "awning": ("#26382E", 0.5, 0.3),
    "clock": ("#EFEBDF", 0.4, 0), "hands": ("#1E1E1E", 0.5, 0), "base": ("#8E8A80", 0.9, 0),
    "plaster": ("#D6C7A6", 0.7, 0), "wainscot": ("#2F5A45", 0.25, 0), "gilt": ("#B39250", 0.35, 0.8),
    "floor": ("#DCD6C8", 0.25, 0), "floorband": ("#34312C", 0.3, 0), "oak": ("#9A6A34", 0.45, 0),
}
W, L = (160.0, 216.4) if MODE == "full" else (120.0, 126.0)
TAG = "" if MODE == "compressed" else " full size"
C = MODE == "full"
HX0, HX1 = (51.0, 109.0) if C else (39.0, 81.0)         # Great Hall inside faces (see the .scad)
HY0, HY1 = (41.0, 199.4) if C else (35.0, 111.0)
SPR = 26.5; HCX = (HX0 + HX1) / 2; HYM = (HY0 + HY1) / 2
TY = L + 40        # station tracks south of the concourse (simplified, at street level)
# (name, camera ft, target ft, lens). x = 0 west face (4th Ave S), x grows east; y = 0 Jackson St front, y grows south.
SHOTS = {"outside": [
    ("1916 view - Jackson St front from the northeast", (W + 70, -120, 22), (W * 0.45, 40, 32), 30),
    ("Jackson St front", (W / 2, -175, 14), (W / 2, 20, 36), 35),
    ("South end and lunette from the tracks", (W + 45, L + 130, 30), (W * 0.45, L - 20, 32), 30),
    ("West side along 4th Ave S", (-150, L * 0.15, 22), (W * 0.2, L * 0.55, 30), 30),
    ("Bird's eye from the northwest", (-130, -150, 210), (W / 2, L / 2, 20), 32),
],
  "interior": [
    ("Great Hall looking south to the lunette", (HCX, HY0 + 6, 6), (HCX, HY1, 24), 16),
    ("Great Hall looking north", (HCX + 8, HY1 - 6, 6), (HCX - 4, HY0, 22), 16),
    ("Great Hall ceiling and skylights", (HCX - 10, HY0 + 10, 5), (HCX + 2, HYM, 50), 14),
  ],
  "cutaway": [
    ("Cutaway - Great Hall from above the southeast", (W + 60, L + 60, 150), (HCX, HYM, 5), 30),
    ("Cutaway - down the hall from the north", (HCX, -60, 140), (HCX, HYM, 0), 32),
  ]}[VARIANT]
EXTRA = ["-D", "ROOF=false", "-D", "CEIL=false"] if VARIANT == "cutaway" else []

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
todo = [s for s in SHOTS if not fresh(os.path.join(OUT, f"Seattle Union Station{TAG} - {s[0]}.png"))]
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
slab("ballast", -400, TY - 1.8, 400, TY + 1.8, -0.30, 0.05, ballast)
bpy.ops.mesh.primitive_cube_add(); t = bpy.context.object; t.name = "ties"
t.location = (-399, TY, 0.12); t.scale = (0.11, 1.3, 0.09); t.data.materials.append(tie)
a = t.modifiers.new("arr", "ARRAY"); a.count = 1290; a.use_relative_offset = False; a.use_constant_offset = True
a.constant_offset_displace = (0.62, 0, 0)
for gg in (-0.7175, 0.7175): slab("rail", -400, TY + gg - 0.04, 400, TY + gg + 0.04, 0.21, 0.37, rail)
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
    for z, rx, pw in ((SPR - 2, 0, 5), (2.0, math.pi, 1.5)):
        bpy.ops.object.light_add(type="AREA"); lt = bpy.context.object
        lt.data.shape = "RECTANGLE"; lt.data.size = (HX1 - HX0 - 4) * FT; lt.data.size_y = (HY1 - HY0 - 4) * FT
        lt.location = (HCX * FT, HYM * FT, z * FT); lt.rotation_euler = (rx, 0, 0)
        lt.data.energy = area * pw; lt.data.color = (1.0, 0.93, 0.82)

for name, c, tgt, lens in todo:
    cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 2000
    el = math.radians(36)   # sun over the camera's shoulder
    az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(35)
    sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
    sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
    sc.render.filepath = os.path.join(OUT, f"Seattle Union Station{TAG} - {name}.png")
    bpy.ops.render.render(write_still=True)
    print("DONE", name, flush=True)
