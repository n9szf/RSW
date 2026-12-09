# Review renders of the Milwaukee Road Snoqualmie (Milwaukee) Ski Bowl lodge and covered platform,
# Hyak, Wash. (Rib Side Works, 9 Dec 2026). Made from render_othello.py; own copy, change freely.
# Run:  blender -b -P render_ski_bowl.py -- <RSW folder> <out_dir> [samples]
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87), scales back to full size
#   and renders 1920x1080 stills on a snowy site. env SHOTS=lodge1939,lodge1938 picks builds;
#   an existing picture is skipped, so a stopped run carries on.
import bpy, sys, os, math, shutil, subprocess, glob
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
RSW, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
SCALE = 87.0
FT = 0.3048
STN = os.path.join(RSW, "export", "Stations", "Washington", "Milwaukee Ski Bowl", "OpenSCAD")
os.makedirs(OUT, exist_ok=True)

def find_openscad():
    for p in [shutil.which("openscad.com"), shutil.which("openscad"),
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
              r"C:\Program Files (x86)\OpenSCAD\openscad.com", r"C:\Program Files (x86)\OpenSCAD\openscad.exe"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")
OSC = find_openscad()
ENV = dict(os.environ, OPENSCADPATH=os.path.join(RSW, "libraries"))

# paint name -> (colour, roughness, metallic). Colours follow each .scad file's PAINTS.
PAINT = {
    "walls": ("#4E3B30", 0.75, 0), "trim": ("#ECE9E0", 0.5, 0), "roof": ("#4A4A47", 0.85, 0),
    "glass": ("#3F5866", 0.05, 0), "doors": ("#5B3F2C", 0.5, 0), "chimney": ("#8E4A36", 0.85, 0),
    "foundation": ("#A8A398", 0.9, 0), "platform": ("#857B6C", 0.9, 0), "shed": ("#CFC8B8", 0.7, 0),
    "shedtrim": ("#6B6258", 0.6, 0), "sign": ("#ECE8DC", 0.6, 0), "letters": ("#1E1E1E", 0.5, 0),
}
EXTRA = set()
SUB = {"brick": "#9A4B35", "chimney": "#9A4B35", "trim": "#4C4F4F", "sash": "#3B3D3C", "doors": "#5B4128"}

# building key, file, x offset (ft) in the yard, per-building colour overrides, shots[, OpenSCAD -D settings]
# shots: (name, camera ft, target ft, lens). Track side is +y; the main line runs along y = 50 ft.
ERA1 = {"walls": "#B39A76", "trim": "#5A4636", "doors": "#6A4E38"}
# key, file, x offset, colour overrides, shots (name, camera ft, target ft, lens), -D settings
# x along the track (x = 0 west end of the 1939 lodge), slope side is -y, main line at y = 66 ft.
BUILD = [
    ("lodge1939", "Milwaukee_Ski_Bowl_Lodge.scad", 0, {}, [
        ("1939-49 - from the slope", (60, -230, 45), (100, 10, 16), 35),
        ("1939-49 - verandah and cross gables", (150, -75, 14), (95, 5, 15), 30),
        ("1939-49 - platform shed and passage from the track", (215, 120, 12), (90, 45, 8), 30),
        ("1939-49 - bird's-eye", (-120, -260, 170), (60, 30, 5), 32)],
        {"ERA": "2"}),
    ("lodge1938", "Milwaukee_Ski_Bowl_Lodge.scad", 0, ERA1, [
        ("1938 - from the slope, as opened", (95, -150, 22), (145, 12, 14), 32),
        ("1938 - from across the main line", (215, 170, 14), (130, 25, 12), 30)],
        {"ERA": "1"}),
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

only = os.environ.get("SHOTS")
for key, fn, xoff, over, shots, *extra in BUILD:
    defs = []
    for k, v in (extra[0] if extra else {}).items(): defs += ["-D", f"{k}={v}"]
    if only and key not in only.split(","): continue
    todo = [s for s in shots if not os.path.exists(os.path.join(OUT, f"Ski Bowl - {s[0]}.png"))]
    if not todo: print("skip", key, flush=True); continue
    stl_dir = os.path.join(OUT, "_stl", key); os.makedirs(stl_dir, exist_ok=True)
    src = os.path.join(STN, fn)
    over = dict(over); yoff = over.pop("_y", 0); plist = over.pop("_paints", None)
    cols = {k: v for k, v in PAINT.items() if (k in plist if plist else k not in EXTRA)}
    for k, v in list(over.items()):
        cols[k] = (v,) + PAINT[k][1:]

    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    s = 0.001 * SCALE
    for p, (col, rough, metal) in cols.items():
        stl = os.path.join(stl_dir, p + ".stl")
        if not os.path.exists(stl):
            r = subprocess.run([OSC, "-D", f'PAINT="{p}"', "-D", f"SCALE={SCALE}"] + defs + ["-o", stl, src],
                               env=ENV, capture_output=True, text=True)
            if r.returncode != 0 and "empty" not in (r.stderr or "").lower(): print(p, r.stderr[-400:], flush=True)
        if not os.path.exists(stl) or os.path.getsize(stl) < 200: continue
        bpy.ops.wm.stl_import(filepath=stl)
        o = bpy.context.selected_objects[0]; o.name = p
        o.scale = (s, s, s); o.data.materials.append(mat(p, col, rough, metal))
        bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
        o.location.y += yoff * FT
        bpy.ops.object.shade_flat()

    # snowy ground, main line along the track side (y = 66 ft)
    snow = mat("snow", "#E9ECEF", 0.55); ballast = mat("ballast", "#77736B", 1.0)
    tie = mat("tie", "#4A3A2C", 0.9); rail = mat("rail", "#5A4A40", 0.5, 0.6)
    slab("ground", -600, -600, 600, 600, -0.30, -0.02, snow)
    TY = 66 * FT
    slab("ballast", -600, TY - 1.8, 600, TY + 1.8, -0.30, 0.05, ballast)
    bpy.ops.mesh.primitive_cube_add(); t = bpy.context.object; t.name = "ties"
    t.location = (-599, TY, 0.12); t.scale = (0.11, 1.3, 0.09); t.data.materials.append(tie)
    a = t.modifiers.new("arr", "ARRAY"); a.count = 1930; a.use_relative_offset = False; a.use_constant_offset = True
    a.constant_offset_displace = (0.62, 0, 0)
    for gg in (-0.7175, 0.7175): slab("rail", -600, TY + gg - 0.04, 600, TY + gg + 0.04, 0.21, 0.37, rail)
    # simple conifers behind (south, up the slope) and beyond the track (north)
    fir = mat("fir", "#2E3B2C", 0.9); bark = mat("bark", "#3B2E25", 0.9)
    import random; random.seed(7)
    for n in range(140):
        x = random.uniform(-500, 500); y = random.choice([random.uniform(-520, -300), random.uniform(130, 420)])
        h = random.uniform(45, 110)
        bpy.ops.mesh.primitive_cone_add(vertices=10, radius1=h * 0.16 * FT, depth=h * 0.85 * FT, location=(x * FT, y * FT, (h * 0.15 + h * 0.425) * FT))
        bpy.context.object.data.materials.append(fir)
        bpy.ops.mesh.primitive_cylinder_add(vertices=6, radius=0.8 * FT, depth=h * 0.2 * FT, location=(x * FT, y * FT, h * 0.1 * FT))
        bpy.context.object.data.materials.append(bark)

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
    sc.view_settings.exposure = -1.6

    for name, c, tgt, lens in todo:
        cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 2000
        el = math.radians(36)   # sun over the camera's shoulder
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(35)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, f"Ski Bowl - {name}.png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)
