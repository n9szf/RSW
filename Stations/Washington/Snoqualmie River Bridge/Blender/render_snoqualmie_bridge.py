# Review renders of the Milwaukee Road Snoqualmie River bridge FF-836 near North Bend (Snoqualmie_River_Bridge.scad).
# Rib Side Works, 9 Dec 2026. Own script (does not touch any shared render script).
# Run:  blender -b -P render_snoqualmie_bridge.py -- [out_dir] [samples]
#   Finds ../OpenSCAD/Snoqualmie_River_Bridge.scad next to this script, exports one STL per paint from
#   OpenSCAD (-D PAINT="<name>", SCALE 87), scales back to full size and renders 1920x1080 stills
#   over the river. A picture that already exists is skipped, so a stopped run carries on.
import bpy, sys, os, math, shutil, subprocess
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
OUT = argv[0] if len(argv) > 0 else os.path.join(HERE, "..", "Renders")
SAMPLES = int(argv[1]) if len(argv) > 1 else 64
SRC = os.path.join(HERE, "..", "OpenSCAD", "Snoqualmie_River_Bridge.scad")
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

PAINT = {"steel": ("#262422", 0.55, 0.35), "timber": ("#6B5A48", 0.9, 0), "ties": ("#4A3A2C", 0.9, 0),
         "rail": ("#5A4A40", 0.5, 0.6), "deck": ("#8C7A62", 0.9, 0), "railing": ("#3A3A3A", 0.6, 0.4),
         "sheath": ("#7A6A55", 0.92, 0)}
# Model: x along the track (bearings at x = 0 and 160 ft, approaches to -50 and 210), water z = 0, rail 24 ft up.
SET = [
    ("1928", {"ERA": '"1928"'}, {}, 24, [
        ("Snoqualmie River bridge - broadside from downstream, 1928", (80, -330, 10), (80, 0, 26), 35),
        ("Snoqualmie River bridge - from the gravel bar, 1928", (-95, -150, 6), (95, 0, 28), 30)]),
    ("1911", {"ERA": '"1911"'}, {"steel": "#3A3A3C"}, 24, [
        ("Snoqualmie River bridge - postcard view, about 1911", (235, -165, 5), (60, 0, 30), 32)]),
    ("trail", {"ERA": '"trail"'}, {"steel": "#5E3A27"}, 24, [
        ("Snoqualmie River bridge - trail today from the river", (40, -260, 4), (85, 0, 28), 35),
        ("Snoqualmie River bridge - trail today through the portal", (-38, 0.5, 29), (160, 0, 33), 24)]),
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

    # Snoqualmie River at low water, gravel bars under the approaches, banks and a wall of firs
    water = mat("water", "#1E3A3C", 0.06, 0.0)
    try:
        water.node_tree.nodes["Principled BSDF"].inputs["Specular IOR Level"].default_value = 0.6
    except Exception: pass
    slab("water", -1500 * FT, -2500 * FT, 1700 * FT, 2500 * FT, -0.6, 0.0, water)
    gravel = mat("gravel", "#9A9080", 0.95)
    slab("gravel bar west", -60 * FT, -400 * FT, -6 * FT, 400 * FT, 0.0, 2.5 * FT, gravel)
    slab("gravel bar east", 166 * FT, -400 * FT, 215 * FT, 400 * FT, 0.0, 2.5 * FT, gravel)
    bank = mat("bank", "#4E5A36", 0.95)
    slab("west bank", -900 * FT, -2500 * FT, -48 * FT, 2500 * FT, 0.0, (rail_h - 3) * FT, bank)
    slab("east bank", 208 * FT, -2500 * FT, 1200 * FT, 2500 * FT, 0.0, (rail_h - 3) * FT, bank)
    firs = mat("firs", "#22301F", 0.95)
    slab("forest", -1500 * FT, 450 * FT, 1700 * FT, 520 * FT, 0.0, 130 * FT, firs)
    slab("forest west", -1500 * FT, -2500 * FT, -160 * FT, 2500 * FT, 0.0, 110 * FT, firs)
    slab("forest east", 320 * FT, -2500 * FT, 1700 * FT, 2500 * FT, 0.0, 110 * FT, firs)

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
