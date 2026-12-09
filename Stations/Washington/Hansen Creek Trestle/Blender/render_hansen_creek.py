# Review renders of the Milwaukee Road Hansen Creek trestle (Hansen_Creek_Trestle.scad, bridge FF-88).
# Rib Side Works, 9 Dec 2026. Own script (adapted from render_tekoa.py; touches no shared script).
# Run:  blender -b -P render_hansen_creek.py -- <RSW folder> <out_dir> [samples]
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87), scales back to full size
#   in metres, adds a forested gully and renders 1920x1080 stills. An existing picture is skipped.
import bpy, bmesh, sys, os, math, shutil, subprocess, random
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
RSW, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
SCALE = 87.0
FT = 0.3048
SRC = os.path.join(RSW, "export", "Stations", "Washington", "Hansen Creek Trestle", "OpenSCAD", "Hansen_Creek_Trestle.scad")
os.makedirs(OUT, exist_ok=True)

def find_openscad():
    for p in [shutil.which("openscad.com"), shutil.which("openscad"),
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
              r"C:\Program Files (x86)\OpenSCAD\openscad.com", r"C:\Program Files (x86)\OpenSCAD\openscad.exe"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")
OSC = find_openscad()

PAINT = {"steel": ("#2A2826", 0.55, 0.3), "concrete": ("#A8A398", 0.9, 0), "ties": ("#4A3A2C", 0.9, 0),
         "rail": ("#5A4A40", 0.5, 0.6), "slab": ("#9C968A", 0.95, 0), "fence": ("#8A8C8C", 0.5, 0.6),
         "wire": ("#6B4A2A", 0.4, 0.8)}
TRAIL = {"steel": "#5E3424"}      # rust brown today (Flickr 2008-2021)

# geometry of the model (feet), as in the .scad: R 640, curve to +y, s along the centre line
R = 640.0; RAIL = 120.0
def P(s): return (R * math.sin(s / R), R * (1 - math.cos(s / R)))
# ground along the centre line: backwalls, towers (rail 72/112/120/90 ft above ground), creek
GPROF = [(-300, 124), (-20, 109), (0, 108), (45, 48), (85, 48), (155, 8), (195, 8), (230, -3),
         (265, 0), (305, 0), (375, 30), (415, 30), (460, 108), (480, 109), (760, 124)]
def g(s):
    for (s0, z0), (s1, z1) in zip(GPROF, GPROF[1:]):
        if s <= s1: t = max(0.0, (s - s0) / (s1 - s0)); return z0 + t * (z1 - z0)
    return GPROF[-1][1]
def ground_z(x, y):
    s = R * math.atan2(x, R - y); d = R - math.hypot(x, R - y)       # d > 0 inside the curve
    cross = 0.08 * d if abs(d) < 40 else math.copysign(3.2 + 0.32 * (abs(d) - 40), d)
    return g(s) + cross

SET = [
    ("railroad", {"ERA": '"railroad"'}, {}, [
        ("Hansen Creek trestle - 1950s, from the hillside", (40, -250, 150), (250, 60, 95), 30),
        ("Hansen Creek trestle - from the creek", (232, -240, 22), (232, 40, 70), 22),
        ("Hansen Creek trestle - under tower 3", (300, -15, 8), (280, 60, 95), 16)]),
    ("trail", {"ERA": '"trail"'}, TRAIL, [
        ("Hansen Creek trestle - trail deck today", (30, 1.0, RAIL + 5.5), (200, 31, RAIL + 9), 30),
        ("Hansen Creek trestle - rusty towers today", (330, -170, 40), (230, 50, 90), 26)]),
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

def aim(obj, target):
    d = Vector(target) - obj.location; obj.rotation_euler = d.to_track_quat("-Z", "Y").to_euler()

def terrain():
    me = bpy.data.meshes.new("gully"); bm = bmesh.new()
    X0, X1, Y0, Y1, N = -500, 900, -700, 700, 140
    vs = []
    for j in range(N + 1):
        row = []
        for i in range(N + 1):
            x = X0 + (X1 - X0) * i / N; y = Y0 + (Y1 - Y0) * j / N
            row.append(bm.verts.new((x * FT, y * FT, ground_z(x, y) * FT)))
        vs.append(row)
    for j in range(N):
        for i in range(N): bm.faces.new((vs[j][i], vs[j][i + 1], vs[j + 1][i + 1], vs[j + 1][i]))
    bm.to_mesh(me); bm.free()
    o = bpy.data.objects.new("gully", me); bpy.context.collection.objects.link(o)
    o.data.materials.append(mat("forest floor", "#4C4A30", 0.95))
    for p in o.data.polygons: p.use_smooth = True
    # Hansen Creek: a strip of water down the gully bottom
    me2 = bpy.data.meshes.new("creek"); bm = bmesh.new(); prev = None
    for k in range(-30, 31):
        d = k * 12.0; th = 232 / R
        cx, cy = (R - d) * math.sin(th), R - (R - d) * math.cos(th)
        nx, ny = math.cos(th), math.sin(th)
        z = ground_z(cx, cy) + 0.6
        a = bm.verts.new(((cx - 6 * nx) * FT, (cy - 6 * ny) * FT, z * FT)); b = bm.verts.new(((cx + 6 * nx) * FT, (cy + 6 * ny) * FT, z * FT))
        if prev: bm.faces.new((prev[0], prev[1], b, a))
        prev = (a, b)
    bm.to_mesh(me2); bm.free()
    o2 = bpy.data.objects.new("creek", me2); bpy.context.collection.objects.link(o2)
    o2.data.materials.append(mat("water", "#3A4A48", 0.1))

def trees(cam_xy):
    random.seed(88)
    bpy.ops.mesh.primitive_cone_add(vertices=8, radius1=1, depth=1)
    cone = bpy.context.object; cone.data.materials.append(mat("fir", "#1F3A24", 0.9)); cone.hide_render = True
    n = 0
    while n < 420:
        x = random.uniform(-450, 880); y = random.uniform(-650, 650)
        s = R * math.atan2(x, R - y); d = R - math.hypot(x, R - y)
        if -40 < s < 500 and abs(d) < 45: continue                       # clear under and beside the bridge
        if math.hypot(x - cam_xy[0], y - cam_xy[1]) < 60: continue
        h = random.uniform(60, 140) if abs(d) > 90 or s < -40 or s > 500 else random.uniform(35, 90)
        o = cone.copy(); o.data = cone.data; bpy.context.collection.objects.link(o); o.hide_render = False
        o.location = (x * FT, y * FT, (ground_z(x, y) + h * 0.55) * FT); o.scale = (h * 0.16 * FT, h * 0.16 * FT, h * FT)
        n += 1

for key, defs, over, shots in SET:
    todo = [s for s in shots if not os.path.exists(os.path.join(OUT, s[0] + ".png"))]
    if not todo: print("skip", key, flush=True); continue
    stl_dir = os.path.join(OUT, "_stl", key); os.makedirs(stl_dir, exist_ok=True)
    dargs = []
    for k, v in defs.items(): dargs += ["-D", f"{k}={v}"]
    for name, c, tgt, lens in todo:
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
        terrain(); trees(c)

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

        cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 3000
        el = math.radians(40)
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(40)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, name + ".png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)
