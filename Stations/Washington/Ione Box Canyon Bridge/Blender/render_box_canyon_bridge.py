# Review renders of the Milwaukee Road (ex I&WN) Pend Oreille River bridge at Box Canyon near Ione
# (Box_Canyon_Bridge.scad). Rib Side Works, Dec 2026. Own script (does not touch any shared render script).
# Run:  blender -b -P render_box_canyon_bridge.py -- [out_dir] [samples]
#   Exports one STL per paint from ../OpenSCAD/Box_Canyon_Bridge.scad (SCALE 87), scales back to full size,
#   builds a simple gorge (rock banks, firs, river) and renders 1920x1080 stills. Existing pictures are skipped.
import bpy, sys, os, math, shutil, subprocess
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
OUT = argv[0] if len(argv) > 0 else os.path.join(HERE, "..", "Renders")
SAMPLES = int(argv[1]) if len(argv) > 1 else 64
SRC = os.path.join(HERE, "..", "OpenSCAD", "Box_Canyon_Bridge.scad")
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

PAINT = {"steel": ("#2B2A29", 0.55, 0.35), "concrete": ("#A39C8E", 0.92, 0),
         "ties": ("#4A3A2C", 0.9, 0), "rail": ("#5A4A40", 0.5, 0.6), "timber": ("#6B5A48", 0.9, 0)}
# Model: x along the track: west abutment x = 0, shore pier 145, east truss bearing 425, girder to 505,
# timber approach to 537; rail 140 ft above the 1910 river. -y is downstream (Box Canyon Dam side).
# (name, steel colour, water level ft, shots [(title, camera ft, target ft, lens)])
SET = [
    ("1916", "#2B2A29", 0, [
        ("Box Canyon bridge - broadside from downstream, Milwaukee Road era", (265, -820, 45), (265, 0, 95), 45),
        ("Box Canyon bridge - from the river under the channel span, 1916", (330, -270, 4), (275, 0, 90), 18)]),
    ("today", "#5A3426", 45, [
        ("Box Canyon bridge - today over the Box Canyon Dam pool", (440, -620, 95), (230, 0, 95), 30),
        ("Box Canyon bridge - from the west bank beside the abutment, today", (-30, -70, 141), (250, 0, 95), 24)]),
]
SHORE = [(-600, 137.5), (-13, 137.5), (-12.5, 111), (5, 111), (30, 100), (60, 88), (100, 70), (130, 44), (134, 36), (158, 36), (172, 10), (190, -10)]
FAR = [(395, -10), (405, 40), (413, 51), (440, 51), (470, 85), (500, 120), (505, 123), (512, 137.5), (1000, 137.5)]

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

def bank(name, prof, m, y0=-1500, y1=1500, base=-20):
    """Extrude an (x, z) ground profile (feet) across the river from y0 to y1."""
    vs, fs = [], []
    for y in (y0, y1):
        for x, z in prof: vs.append((x * FT, y * FT, z * FT))
        for x, z in (prof[-1], prof[0]): vs.append((x * FT, y * FT, base * FT))
    n = len(prof) + 2
    fs.append(list(range(n))); fs.append(list(range(2 * n - 1, n - 1, -1)))
    for i in range(n): j = (i + 1) % n; fs.append([i, j, n + j, n + i])
    me = bpy.data.meshes.new(name); me.from_pydata(vs, [], fs); me.update()
    o = bpy.data.objects.new(name, me); bpy.context.collection.objects.link(o); o.data.materials.append(m)
    return o

def aim(obj, target):
    d = Vector(target) - obj.location; obj.rotation_euler = d.to_track_quat("-Z", "Y").to_euler()

stl_dir = os.path.join(OUT, "_stl"); os.makedirs(stl_dir, exist_ok=True)
for key, steel, water_z, shots in SET:
    todo = [s for s in shots if not os.path.exists(os.path.join(OUT, s[0] + ".png"))]
    if not todo: print("skip", key, flush=True); continue
    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    s = 0.001 * SCALE
    for p, (col, rough, metal) in PAINT.items():
        stl = os.path.join(stl_dir, p + ".stl")
        if not os.path.exists(stl):
            r = subprocess.run([OSC, "-D", f'PAINT="{p}"', "-D", f"SCALE={SCALE}", "-o", stl, SRC], capture_output=True, text=True)
            if r.returncode != 0: print(p, r.stderr[-400:], flush=True)
        if not os.path.exists(stl) or os.path.getsize(stl) < 200: continue
        bpy.ops.wm.stl_import(filepath=stl)
        o = bpy.context.selected_objects[0]; o.name = p
        o.scale = (s, s, s); o.data.materials.append(mat(p, steel if p == "steel" else col, rough, metal))
        bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
        bpy.ops.object.shade_flat()

    rock = mat("rock", "#5F5A52", 0.95); moss = mat("moss", "#4A5532", 0.95); firs = mat("firs", "#1F2C1C", 0.95)
    bank("shore bank", SHORE, rock); bank("far bank", FAR, rock)
    slab("shore top", -1500 * FT, -1500 * FT, -20 * FT, 1500 * FT, 100 * FT, 137.6 * FT, moss)
    slab("far top", 515 * FT, -1500 * FT, 1500 * FT, 1500 * FT, 100 * FT, 137.6 * FT, moss)
    slab("firs west", -1500 * FT, -1500 * FT, -110 * FT, 1500 * FT, 137 * FT, 215 * FT, firs)
    slab("firs east", 620 * FT, -1500 * FT, 1500 * FT, 1500 * FT, 137 * FT, 220 * FT, firs)
    water = mat("water", "#1D3A40", 0.05)
    try: water.node_tree.nodes["Principled BSDF"].inputs["Specular IOR Level"].default_value = 0.6
    except Exception: pass
    slab("water", -1500 * FT, -3000 * FT, 1500 * FT, 3000 * FT, (water_z - 30) * FT, water_z * FT, water)
    # ground under the gorge floor so the river has a bed
    slab("river bed", -1500 * FT, -3000 * FT, 1500 * FT, 3000 * FT, -40 * FT, -25 * FT, rock)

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
