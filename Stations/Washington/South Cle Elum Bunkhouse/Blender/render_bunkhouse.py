# Review renders of the Milwaukee Road South Cle Elum trainmen's bunkhouse (Rib Side Works, 9 Dec 2026).
# Made from render_boylston.py; kept separate so the two can change on their own.
# Run:  blender -b -P render_bunkhouse.py -- <South_Cle_Elum_Bunkhouse.scad> <out_dir> [samples]
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87) for each build (outside,
#   inn colours, roof off, upper floor off, dollhouse), scales back to full size in metres and renders
#   1920x1080 stills. env SHOTS=outside,roof,... picks builds; an existing picture is skipped.
import bpy, sys, os, math, shutil, subprocess
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
SRC, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
SCALE = 87.0
FT = 0.3048
os.makedirs(OUT, exist_ok=True)

def find_openscad():
    for p in [shutil.which("openscad.com"), shutil.which("openscad"),
              r"C:\Program Files (x86)\OpenSCAD\openscad.com", r"C:\Program Files (x86)\OpenSCAD\openscad.exe",
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")
OSC = find_openscad()

# paint -> (colour, roughness, metallic); railroad colours from the .scad, inn colours below
PAINT = {
    "walls": ("#BDBDB6", 0.75, 0), "skirt": ("#55585A", 0.85, 0), "trim": ("#55585A", 0.5, 0),
    "sash": ("#55585A", 0.4, 0), "doors": ("#4A2E1C", 0.5, 0), "glass": ("#2E3E48", 0.05, 0),
    "roof": ("#4E4A46", 0.85, 0), "chimney": ("#8E4A36", 0.85, 0), "foundation": ("#8E8A84", 0.9, 0),
    "porchdeck": ("#6E6458", 0.9, 0), "panelling": ("#B9874F", 0.45, 0), "floor": ("#7A5A3C", 0.55, 0),
    "bed": ("#3A3A3C", 0.4, 0.6), "blanket": ("#7B2F2A", 0.95, 0), "linen": ("#E8E4DA", 0.9, 0),
    "furniture": ("#5E3F24", 0.5, 0), "fixture": ("#EDEDE8", 0.15, 0), "stove": ("#232323", 0.5, 0.4),
}
INN = {"walls": "#4D6C99", "skirt": "#3E5A82", "trim": "#F2F2EE", "sash": "#F2F2EE", "doors": "#7A2A26", "roof": "#C9C7BF"}

# x = 0 rear (west), front gable faces east (x = 51); y = 0 south side; wing runs north from y = 26.
# build key, -D settings, colour overrides, shots [(name, camera ft, target ft, lens)]
BUILD = [
    ("outside", {"CUT": '"none"', "INTERIOR": "false"}, {}, [
        ("Front gable and porch from the south-east", (98, -42, 12), (30, 22, 15), 30),
        ("Wing facade from the north-east", (100, 118, 14), (20, 52, 15), 26),
        ("Rear and wing from the north-west", (-58, 112, 22), (14, 42, 14), 28),
        ("From above, south-east", (115, -75, 95), (25, 40, 8), 30)]),
    ("inn", {"CUT": '"none"', "ERA": '"inn"', "INTERIOR": "false"}, INN, [
        ("Iron Horse Inn colours, 1990s-2018", (98, -42, 12), (30, 22, 15), 30)]),
    ("roof", {"CUT": '"roof"'}, {}, [
        ("Cutaway - roof lifted off, upper floor", (100, -62, 105), (26, 38, 8), 28),
        ("Cutaway - upper rooms in the wing", (62, 115, 80), (14, 56, 10), 30)]),
    ("ground", {"CUT": '"ground"'}, {}, [
        ("Cutaway - upper floor lifted off, ground floor", (100, -62, 105), (26, 38, 4), 28),
        ("Cutaway - lobby, stair and stove", (78, -14, 44), (40, 12, 2), 26)]),
    ("section", {"CUT": '"section"'}, {}, [
        ("Dollhouse - south side open", (80, -58, 26), (28, 16, 9), 26),
        ("Dollhouse - wing facade open", (78, 92, 24), (20, 54, 9), 26)]),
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
for key, defs, over, shots in BUILD:
    if only and key not in only.split(","): continue
    todo = [s for s in shots if not os.path.exists(os.path.join(OUT, f"Bunkhouse - {s[0]}.png"))]
    if not todo: print("skip", key, flush=True); continue
    stl_dir = os.path.join(OUT, "_stl", key); os.makedirs(stl_dir, exist_ok=True)
    dl = sum([["-D", f"{k}={v}"] for k, v in defs.items()], [])
    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    s = 0.001 * SCALE
    for p, (col, rough, metal) in PAINT.items():
        stl = os.path.join(stl_dir, p + ".stl")
        if not os.path.exists(stl):
            r = subprocess.run([OSC, "-D", f'PAINT="{p}"', "-D", f"SCALE={SCALE}", "-D", 'PART="all"'] + dl + ["-o", stl, SRC],
                               capture_output=True, text=True)
            if r.returncode != 0 and "empty" not in (r.stderr or "").lower(): print(p, r.stderr[-400:], flush=True)
        if not os.path.exists(stl) or os.path.getsize(stl) < 200: continue
        bpy.ops.wm.stl_import(filepath=stl)
        o = bpy.context.selected_objects[0]; o.name = p
        o.scale = (s, s, s); o.data.materials.append(mat(p, over.get(p, col), rough, metal))
        bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
        bpy.ops.object.shade_flat()

    # ground, gravel drive along the front (east), the yard tracks to the north (ESTIMATE)
    grass = mat("grass", "#6E6A4C", 0.95); gravel = mat("gravel", "#8A8478", 1.0)
    slab("ground", -400, -400, 400, 400, -0.60, -0.02, grass)
    slab("drive", 64 * FT, -400, 84 * FT, 400, -0.30, -0.005, gravel)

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
    sc.view_settings.exposure = -1.0
    if key not in ("outside", "inn"):
        sc.view_settings.exposure = -1.1        # Seattle interior lesson: more contrast, softer fill
        for lk in ("AgX - Medium High Contrast", "AgX - High Contrast", "Medium High Contrast", "High Contrast"):
            try: sc.view_settings.look = lk; break
            except Exception: pass
        # soft fill over each storey of both units, so rooms are not black where the sun cannot reach
        for (x0, x1, y0, y1) in ((1, 50, 1, 25), (1, 27, 26, 76)):
            for z, pw in ((10.0, 1.2), (19.0, 1.2)):
                bpy.ops.object.light_add(type="AREA"); lt = bpy.context.object
                lt.data.shape = "RECTANGLE"; lt.data.size = (x1 - x0) * FT; lt.data.size_y = (y1 - y0) * FT
                lt.location = ((x0 + x1) / 2 * FT, (y0 + y1) / 2 * FT, z * FT)
                lt.data.energy = (x1 - x0) * (y1 - y0) * FT * FT * pw; lt.data.color = (1.0, 0.92, 0.80)

    for name, c, tgt, lens in todo:
        cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 2000
        el = math.radians(40)   # sun over the camera's shoulder
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(35)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, f"Bunkhouse - {name}.png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)
