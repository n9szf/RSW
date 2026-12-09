# Review renders of the Milwaukee Road Beverly (Columbia River) bridge section (Beverly_Bridge.scad).
# Rib Side Works, 9 Dec 2026. Own script (does not touch any shared render script).
# Run:  blender -b -P render_beverly.py -- [out_dir] [samples]
#   Finds ../OpenSCAD/Beverly_Bridge.scad next to this script, exports one STL per paint from
#   OpenSCAD (-D PAINT="<name>", SCALE 87), scales back to full size and renders 1920x1080 stills
#   over water. A picture that already exists is skipped, so a stopped run carries on.
import bpy, sys, os, math, shutil, subprocess
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
OUT = argv[0] if len(argv) > 0 else os.path.join(HERE, "..", "Renders")
SAMPLES = int(argv[1]) if len(argv) > 1 else 64
SRC = os.path.join(HERE, "..", "OpenSCAD", "Beverly_Bridge.scad")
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

PAINT = {"steel": ("#262422", 0.55, 0.35), "concrete": ("#B3AC9F", 0.9, 0), "ties": ("#4A3A2C", 0.9, 0),
         "rail": ("#5A4A40", 0.5, 0.6), "wire": ("#B87333", 0.35, 0.8), "slab": ("#C2BEB4", 0.9, 0),
         "railing": ("#3A3A3A", 0.6, 0.4)}
TRAIL = {"steel": "#5E3A27"}

# Model: x along the track (deck span 0-220 ft, through span 229-498 ft), y < 0 downstream, water z = 0.
# key, -D settings, colour overrides, rail height, shots: (name, camera ft, target ft, lens)
SET = [
    ("electric", {"ERA": '"electric"', "RAIL_H": 50}, {}, 50, [
        ("Beverly bridge - broadside from downstream, 1960s", (250, -620, 30), (250, 0, 38), 40),
        ("Beverly bridge - junction pier and through span", (150, -150, 14), (300, 0, 52), 26),
        ("Beverly bridge - on the deck span looking east", (40, -5, 58), (330, 0, 66), 30)]),
    ("1909", {"ERA": '"1909"', "RAIL_H": 95}, {}, 95, [
        ("Beverly bridge - as built 1909, river at low water", (180, -560, 25), (260, 0, 60), 36)]),
    ("trail", {"ERA": '"trail"', "RAIL_H": 50}, TRAIL, 50, [
        ("Beverly bridge - trail deck today", (-25, 3, 56), (300, 0, 62), 26)]),
]

def hexcol(h):
    h = h.lstrip("#"); c = [int(h[i:i + 2], 16) / 255 for i in (0, 2, 4)]
    return [x / 12.92 if x <= 0.04045 else ((x + 0.055) / 1.055) ** 2.4 for x in c] + [1.0]

def mat(name, col, rough, metal=0.0):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = hexcol(col)
    b.inputs["Roughness"].default_value = rough; b.inputs["Metallic"].default_value = metal
    return m

def slab(name, x0, y0, x1, y1, z0, z1, m):
    bpy.ops.mesh.primitive_cube_add(); o = bpy.context.object; o.name = name
    o.location = ((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2)
    o.scale = ((x1 - x0) / 2, (y1 - y0) / 2, (z1 - z0) / 2)
    o.data.materials.append(m); return o

def aim(obj, target):
    d = Vector(target) - obj.location; obj.rotation_euler = d.to_track_quat("-Z", "Y").to_euler()

for key, defs, over, rail_h, shots in SET:
    todo = [s for s in shots if not os.path.exists(os.path.join(OUT, s[0] + ".png"))]
    if not todo: print("skip", key, flush=True); continue
    stl_dir = os.path.join(OUT, "_stl", key); os.makedirs(stl_dir, exist_ok=True)
    dargs = []
    for k, v in defs.items(): dargs += ["-D", f"{k}={v}"]
    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    s = 0.001 * SCALE
    for p, (col, rough, metal) in PAINT.items():
        col = over.get(p, col)
        stl = os.path.join(stl_dir, p + ".stl")
        if not os.path.exists(stl):
            r = subprocess.run([OSC, "-D", f'PAINT="{p}"', "-D", f"SCALE={SCALE}"] + dargs + ["-o", stl, SRC],
                               capture_output=True, text=True)
            if r.returncode != 0 and "empty" not in (r.stderr or "").lower(): print(p, r.stderr[-400:], flush=True)
        if not os.path.exists(stl) or os.path.getsize(stl) < 200: continue
        bpy.ops.wm.stl_import(filepath=stl)
        o = bpy.context.selected_objects[0]; o.name = p
        o.scale = (s, s, s); o.data.materials.append(mat(p, col, rough, metal))
        bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
        bpy.ops.object.shade_flat()

    # water (Wanapum pool today; the 1909 view uses the same plane with the rail 95 ft up),
    # gravel bars / shore far upstream, and the Saddle Mountains as a dark distant wall
    water = mat("water", "#1E3A3C", 0.06, 0.0)
    try:
        water.node_tree.nodes["Principled BSDF"].inputs["Specular IOR Level"].default_value = 0.6
    except Exception: pass
    slab("water", -2500 * FT, -3000 * FT, 3000 * FT, 3000 * FT, -0.6, 0.0, water)
    shore = mat("shore", "#8A7F5E", 0.95)
    slab("east bank", 700 * FT, -3000 * FT, 1800 * FT, 3000 * FT, 0.0, 3 * FT, shore)
    hills = mat("hills", "#5B5048", 0.95)
    slab("Saddle Mountains", -3000 * FT, 2600 * FT, 3500 * FT, 2800 * FT, 0.0, 700 * FT, hills)

    w = bpy.data.worlds.new("sky"); sc.world = w; w.use_nodes = True
    sky = w.node_tree.nodes.new("ShaderNodeTexSky")
    for st in ("NISHITA", "MULTIPLE_SCATTERING", "SINGLE_SCATTERING"):
        try: sky.sky_type = st; break
        except Exception: pass
    sky.sun_disc = False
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
    sc.view_settings.exposure = -1.0

    for name, c, tgt, lens in todo:
        cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 5000
        el = math.radians(34)
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(40)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, name + ".png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)
