# Review renders of the Milwaukee Road Puyallup River bridge FF-276, Tacoma (Puyallup_River_Bridge.scad).
# Rib Side Works, 9 Dec 2026. Own script (does not touch the other render scripts).
# Run:  blender -b -P render_puyallup.py -- <out_dir> [samples]   (the .scad is found next to this folder)
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87), scales back to full size
#   in metres and renders 1920x1080 stills. An existing picture is skipped, so a stopped run carries on.
import bpy, sys, os, math, shutil, subprocess
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
OUT = argv[0]
SAMPLES = int(argv[1]) if len(argv) > 1 else 64
SCALE = 87.0
FT = 0.3048
SRC = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "OpenSCAD", "Puyallup_River_Bridge.scad")
os.makedirs(OUT, exist_ok=True)

def find_openscad():
    for p in [shutil.which("openscad.com"), shutil.which("openscad"),
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
              r"C:\Program Files (x86)\OpenSCAD\openscad.com", r"C:\Program Files (x86)\OpenSCAD\openscad.exe"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")
OSC = find_openscad()

# paint -> (colour, roughness, metallic), as in the .scad PAINTS
PAINT = {"timber": ("#5B4A3A", 0.85, 0), "rods": ("#2B2A28", 0.5, 0.6), "ties": ("#4A3A2C", 0.9, 0),
         "rail": ("#5A4A40", 0.5, 0.6), "siding": ("#6E4A3C", 0.85, 0), "roof": ("#4E4C4A", 0.9, 0)}
NEW = {"timber": "#8A7660", "ties": "#6A563F"}     # fresh timber

# era key, -D settings, colour overrides, shots: (name, camera ft, target ft, lens)
# Model: x along the track (truss 0-150 ft, west end at x = 0), y < 0 south side, rail 24 ft above low water.
SET = [
    ("covered", {"ERA": '"covered"', "N_APPROACH": 6}, {}, [
        ("Puyallup FF-276 - three-quarter, 1909-1917", (-90, -180, 36), (70, 0, 28), 30),
        ("Puyallup FF-276 - broadside from the river", (75, -300, 6), (75, 0, 26), 32),
        ("Puyallup FF-276 - west portal at track level", (-70, 2, 29.5), (40, 0, 35), 32),
        ("Puyallup FF-276 - end tower and framed bents", (-45, -42, 10), (-20, 0, 18), 26)]),
    ("open", {"ERA": '"open"', "N_APPROACH": 6}, NEW, [
        ("Puyallup FF-276 - truss without housing (ERA open)", (-90, -180, 36), (70, 0, 28), 30)]),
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

for key, defs, over, shots in SET:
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

    # Puyallup River on the tideflats: low mud banks, grey glacial water between the end towers
    grav = mat("mud", "#7A7262", 0.95); water = mat("water", "#6B706A", 0.08); grass = mat("grass", "#5E6440", 0.95)
    slab("flats_w", -500 * FT, -700 * FT, -6 * FT, 600 * FT, -0.30, 0.6, grass)
    slab("flats_e", 156 * FT, -700 * FT, 650 * FT, 600 * FT, -0.30, 0.6, grass)
    slab("bank", -6 * FT, -700 * FT, 156 * FT, 600 * FT, -0.30, 0.2, grav)
    slab("river", 6 * FT, -700 * FT, 144 * FT, 600 * FT, -0.05, 0.3, water)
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
        cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 3000
        el = math.radians(38)
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(40)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, name + ".png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)
