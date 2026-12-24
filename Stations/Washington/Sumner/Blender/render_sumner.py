# Review renders of the Milwaukee Road Sumner, Wash. depot and yard (Rib Side Works, Dec 2026).
# Made from render_duvall.py; kept separate so the two can change on their own.
# Run:  blender -b -P render_sumner.py -- <RSW folder> <out_dir> [samples]
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87), scales back to full size
#   in metres and renders 1920x1080 stills. env SHOTS=depot,depot_1978,interior,interior_cut,yard,toolhouse
#   picks builds; an existing picture is skipped, so a stopped run carries on.
#   Interior shots use the settings Tom approved for Seattle Union Station (exposure -1.1,
#   AgX Medium High Contrast, soft area lights inside).
import bpy, sys, os, math, shutil, subprocess, glob
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
RSW, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
SCALE = 87.0
FT = 0.3048
STN = os.path.join(RSW, "export", "Stations", "Washington", "Sumner", "OpenSCAD")
os.makedirs(OUT, exist_ok=True)

def find_openscad():
    for p in [shutil.which("openscad.com"), shutil.which("openscad"),
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
              r"C:\Program Files (x86)\OpenSCAD\openscad.com", r"C:\Program Files (x86)\OpenSCAD\openscad.exe"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")
OSC = find_openscad()
ENV = dict(os.environ, OPENSCADPATH=os.path.join(RSW, "libraries"))

# depot paint name -> (colour, roughness, metallic); ERA 1 colours from Sumner_Depot.scad
DEPOT1 = {
    "walls": ("#BDBDB6", 0.75, 0), "wainscot": ("#55585A", 0.75, 0), "gable": ("#E6E3DA", 0.75, 0),
    "trim": ("#55585A", 0.55, 0), "roof": ("#4B4946", 0.85, 0), "glass": ("#3F5866", 0.05, 0),
    "doors": ("#55585A", 0.55, 0), "foundation": ("#A8A398", 0.9, 0), "platform": ("#8A7E6E", 0.9, 0),
    "chimney": ("#8E4A36", 0.85, 0), "sash": ("#55585A", 0.4, 0), "sign": ("#ECE8DC", 0.6, 0),
    "letters": ("#1E1E1E", 0.5, 0), "lining": ("#D8CCA6", 0.8, 0), "floor": ("#9C7A52", 0.7, 0),
    "furniture": ("#6B4A2E", 0.6, 0), "iron": ("#2B2B2B", 0.45, 0.3),
}
DEPOT2 = dict(DEPOT1, walls=("#AEB7A6", 0.75, 0), wainscot=("#AEB7A6", 0.75, 0), gable=("#AEB7A6", 0.75, 0),
              trim=("#E8E6DE", 0.55, 0), sash=("#E8E6DE", 0.4, 0), doors=("#7C8577", 0.55, 0))
# yard paints are the hex colours themselves (Sumner_Yard.scad, ERA 1)
YARD = {h: (h, r, m) for h, r, m in [("#7D7264", 0.9, 0), ("#5E554A", 0.85, 0), ("#46433F", 0.85, 0), ("#B9B3A6", 0.8, 0),
        ("#2B2B2B", 0.45, 0.4), ("#5C5246", 0.9, 0), ("#8F7556", 0.75, 0), ("#2E2E2E", 0.45, 0.3), ("#8B3A2E", 0.5, 0),
        ("#6B4A2E", 0.65, 0), ("#3F5866", 0.05, 0), ("#9A958C", 0.9, 0)]}
TRACK_Y = 42     # main line centre, ft from the depot town wall (ESTIMATE)
D = "Sumner_Depot.scad"; Y = "Sumner_Yard.scad"

# build key, [(file, paints, -D settings)], shots (name, camera ft, target ft, lens), interior?
# x = 0 depot freight (west) end, track side +y; the yard buildings stand west of the depot (x < 0).
BUILD = [
    ("depot", [(D, DEPOT1, {"ERA": "1"})], [
        ("Depot ERA 1 - track side from the east, as in 1978", (100, 66, 9), (30, 14, 9), 32),
        ("Depot ERA 1 - track side", (30, 92, 14), (30, 12, 9), 30),
        ("Depot ERA 1 - town side and freight dock", (-34, -48, 16), (24, 12, 8), 30)], False),
    ("depot_1978", [(D, DEPOT2, {"ERA": "2"})], [
        ("Depot 1978 - pale grey-green, from the east", (100, 66, 9), (30, 14, 9), 32)], False),
    ("scene", [(D, DEPOT1, {"ERA": "1"}), (Y, YARD, {"GROUND": "0"})], [
        ("Sumner station ground - depot, tool house, shed and water tank", (30, 150, 48), (-8, 10, 8), 22),
        ("Sumner looking east past the water tank (tank place estimated)", (-125, 44, 9), (0, 14, 17), 24)], False),
    ("interior", [(D, DEPOT1, {"ERA": "1", "CUT": "1"})], [
        ("Interior - roof lifted off, from above the town side", (30, -28, 66), (30, 12, 1), 28),
        ("Interior - waiting room toward the office", (56, 4, 32), (34, 16, 2), 30)], True),
    ("interior_cut", [(D, DEPOT1, {"ERA": "1", "CUT": "2"})], [
        ("Cutaway - walls cut at 7.5 ft, track side", (40, 62, 34), (28, 12, 2), 30),
        ("Cutaway - office, bay and freight room", (14, -20, 28), (22, 16, 3), 32)], True),
    ("toolhouse", [(Y, YARD, {"BLDG": '"toolhouse"', "CUT": "1", "GROUND": "0"})], [
        ("Tool house - roof off, motor car inside", (30, -14, 26), (10, 7, 2), 30)], True),
]
EXTRA = set()
SUB = {}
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
for key, files, shots, inside in BUILD:
    if only and key not in only.split(","): continue
    todo = [s for s in shots if not os.path.exists(os.path.join(OUT, f"Sumner - {s[0]}.png"))]
    if not todo: print("skip", key, flush=True); continue
    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    s = 0.001 * SCALE
    for fi, (fn, cols, dd) in enumerate(files):
        defs = []
        for k, v in dd.items(): defs += ["-D", f"{k}={v}"]
        stl_dir = os.path.join(OUT, "_stl", f"{key}_{fi}"); os.makedirs(stl_dir, exist_ok=True)
        src = os.path.join(STN, fn)
        for p, (col, rough, metal) in cols.items():
            stl = os.path.join(stl_dir, p.lstrip("#") + ".stl")
            if not os.path.exists(stl):
                r = subprocess.run([OSC, "-D", f'PAINT="{p}"', "-D", f"SCALE={SCALE}"] + defs + ["-o", stl, src],
                                   env=ENV, capture_output=True, text=True)
                if r.returncode != 0 and "empty" not in (r.stderr or "").lower(): print(p, r.stderr[-400:], flush=True)
            if not os.path.exists(stl) or os.path.getsize(stl) < 200: continue
            bpy.ops.wm.stl_import(filepath=stl)
            o = bpy.context.selected_objects[0]; o.name = f"{fn}_{p}"
            o.scale = (s, s, s); o.data.materials.append(mat(p, col, rough, metal))
            bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
            bpy.ops.object.shade_flat()

    # ground, main line along the track side (y = 50 ft for the depot; the others sit further back)
    grass = mat("grass", "#6E6A4C", 0.95); ballast = mat("ballast", "#77736B", 1.0)
    tie = mat("tie", "#4A3A2C", 0.9); rail = mat("rail", "#5A4A40", 0.5, 0.6)
    g = slab("ground", -400, -400, 400, 400, -0.30, -0.02, grass)
    if True:                                             # main line along the track side
        TY = TRACK_Y * FT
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
    sc.view_settings.exposure = -1.1 if inside else -1.0
    if inside:
        try: sc.view_settings.look = "AgX - Medium High Contrast"
        except Exception: pass
        for lx, ly in ((12, 12), (30, 12), (48, 12)):        # soft lights under the ceiling line (depot frame)
            bpy.ops.object.light_add(type="AREA", location=(lx * FT, ly * FT, 12.5 * FT))
            al = bpy.context.object; al.data.energy = 5 * 10; al.data.size = 6 * FT

    for name, c, tgt, lens in todo:
        cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 2000
        el = math.radians(36)   # sun over the camera's shoulder
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(35)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, f"Sumner - {name}.png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)
