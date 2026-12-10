# Review renders of the CM&PS Seattle city ticket office storefront, ca. 1912 (Rib Side Works, 9 Dec 2026).
# Made from render_seattle_union_station.py; kept separate so the two can change on their own.
# Run:  blender -b -P render_seattle_ticket_office.py -- <Seattle_Ticket_Office.scad> <out_dir> [samples] [outside|interior|cutaway]
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87, PART "all"), scales back to full size
#   in metres and renders 1920x1080 stills. cutaway = removable top left off (ROOF=false).
#   A picture newer than the .scad file is skipped, so a stopped run carries on.
import bpy, sys, os, math, shutil, subprocess
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
SRC, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
VARIANT = argv[3] if len(argv) > 3 else "outside"
SCALE = 87.0
FT = 0.3048
L, D = 66.0, 36.0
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
    "terracotta": ("#E2DAC6", 0.7, 0), "granite": ("#9C978E", 0.8, 0), "storefront": ("#3A2D22", 0.45, 0),
    "doors": ("#46352A", 0.45, 0), "glass": ("#2E3C44", 0.03, 0), "fascia": ("#26221F", 0.35, 0),
    "letters": ("#D9C27A", 0.3, 0.8), "sash": ("#3A2D22", 0.45, 0), "floor": ("#BDB5A5", 0.35, 0),
    "inlay": ("#4E443A", 0.35, 0), "wainscot": ("#4A3526", 0.4, 0), "plaster": ("#8E8370", 0.85, 0),
    "ceiling": ("#D6CCB4", 0.85, 0), "wood": ("#4A3526", 0.35, 0), "marble": ("#2B2826", 0.15, 0),
    "frame": ("#A88A4A", 0.35, 0.7), "painting": ("#61727A", 0.8, 0), "metal": ("#2C2C2A", 0.5, 0.6),
    "globes": ("#F2EEE4", 0.3, 0), "sidewalk": ("#A9A59B", 0.95, 0), "party": ("#7E6E5E", 0.9, 0),
    "roofing": ("#3E3B38", 0.9, 0), "paper": ("#E8E1CF", 0.8, 0),
}
# (name, camera ft, target ft, lens). x along the long face (x = L is the corner), y = 0 the long street face.
SHOTS = {
  "outside": [
    ("1912 view - the corner", (L + 30, -42, 6), (L - 12, 8, 12), 24),
    ("Long street face", (30, -62, 9), (30, 0, 13), 26),
    ("Short street face", (L + 52, 18, 8), (L, 18, 13), 26),
    ("From above the corner", (L + 70, -80, 75), (L / 2, D / 2, 10), 30),
  ],
  "interior": [
    ("Interior - counter and end wall", (L - 7, 7, 5.6), (0, 23, 6.5), 17),
    ("Interior - behind the counter", (9, D - 3.5, 5.6), (L, 9, 5.5), 17),
    ("Interior - from the corner door", (L - 3, 3, 5.6), (20, 14, 5), 20),
  ],
  "cutaway": [
    ("Cutaway - from above the corner", (L + 38, -48, 68), (L / 2, D / 2, 2), 28),
    ("Cutaway - down the room", (-28, D / 2 - 6, 62), (L / 2 + 4, D / 2, 0), 26),
  ],
}[VARIANT]
EXTRA = ["-D", "ROOF=false"] if VARIANT == "cutaway" else []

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
    if name == "globes" and VARIANT != "outside":
        for k in ("Emission Color", "Emission"):
            if k in b.inputs: b.inputs[k].default_value = (1.0, 0.86, 0.62, 1.0); break
        if "Emission Strength" in b.inputs: b.inputs["Emission Strength"].default_value = 6.0
    return m

def slab(name, x0, y0, x1, y1, z0, z1, m):
    bpy.ops.mesh.primitive_cube_add(); o = bpy.context.object; o.name = name
    o.location = ((x0 + x1) / 2 * FT, (y0 + y1) / 2 * FT, (z0 + z1) / 2 * FT)
    o.scale = ((x1 - x0) / 2 * FT, (y1 - y0) / 2 * FT, (z1 - z0) / 2 * FT)
    o.data.materials.append(m); return o

def aim(obj, target):
    d = Vector(target) - obj.location; obj.rotation_euler = d.to_track_quat("-Z", "Y").to_euler()

SRC_T = os.path.getmtime(SRC)       # a picture or STL older than the .scad file is made again
def fresh(f): return os.path.exists(f) and os.path.getmtime(f) > SRC_T
todo = [s for s in SHOTS if not fresh(os.path.join(OUT, f"Seattle ticket office - {s[0]}.png"))]
if not todo: sys.exit(0)
stl_dir = os.path.join(OUT, "_stl" + ("_cut" if VARIANT == "cutaway" else "")); os.makedirs(stl_dir, exist_ok=True)
bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
s = 0.001 * SCALE
for p, (col, rough, metal) in PAINT.items():
    stl = os.path.join(stl_dir, p + ".stl")
    if not fresh(stl):
        r = subprocess.run([OSC, "-D", f'PAINT="{p}"', "-D", f"SCALE={SCALE}", "-D", 'PART="all"'] + EXTRA + ["-o", stl, SRC],
                           capture_output=True, text=True)
        if r.returncode != 0 and "empty" not in (r.stderr or "").lower(): print(p, r.stderr[-400:], flush=True)
    if not os.path.exists(stl) or os.path.getsize(stl) < 200: continue
    bpy.ops.wm.stl_import(filepath=stl)
    o = bpy.context.selected_objects[0]; o.name = p
    o.scale = (s, s, s); o.data.materials.append(mat(p, col, rough, metal))
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    bpy.ops.object.shade_flat()

# street, neighbours (the rest of the block, plain masses), streetcar rails on the long-face street
street = mat("street", "#5E5A55", 0.95); brick = mat("brick", "#BFB6A2", 0.9); rail = mat("rail", "#4A4440", 0.5, 0.6)
slab("street", -300, -300, 300, 300, -0.75, -0.5, street)
if VARIANT != "cutaway":
    slab("neighbour_w", -60, 0.2, 0, D + 40, 0, 31, brick)
    slab("neighbour_n", 0, D, L - 0.2, D + 40, 0, 31, brick)
for yy in (-26, -21):
    for g in (-2.35, 2.35): slab("streetrail", -300, yy + g - 0.12, 300, yy + g + 0.12, -0.5, -0.42, rail)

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
if VARIANT == "interior":      # more contrast inside (settings from the Union Station interior fix)
    for lk in ("AgX - Medium High Contrast", "AgX - High Contrast", "Medium High Contrast", "High Contrast"):
        try: sc.view_settings.look = lk; break
        except Exception: pass
if VARIANT != "outside":       # soft light from the ceiling (the street windows alone leave the back dark)
    area = (L - 4) * (D - 4) * FT * FT
    for z, rx, pw in ((15.0, 0, 4), (1.5, math.pi, 1.2)):
        bpy.ops.object.light_add(type="AREA"); lt = bpy.context.object
        lt.data.shape = "RECTANGLE"; lt.data.size = (L - 6) * FT; lt.data.size_y = (D - 6) * FT
        lt.location = (L / 2 * FT, D / 2 * FT, z * FT); lt.rotation_euler = (rx, 0, 0)
        lt.data.energy = area * pw; lt.data.color = (1.0, 0.93, 0.82)

for name, c, tgt, lens in todo:
    cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 2000
    cam.data.clip_start = 0.05
    el = math.radians(40)    # sun over the camera's shoulder
    az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(35)
    sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
    sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
    sc.render.filepath = os.path.join(OUT, f"Seattle ticket office - {name}.png")
    bpy.ops.render.render(write_still=True)
    print("DONE", name, flush=True)
