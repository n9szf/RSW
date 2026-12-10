# Review renders of the South Cle Elum, Wash. station group (depot, Substation No. 24, freight house,
# operator's bungalow, bunkhouse, roundhouse and turntable - added 28 Nov 2026).
# Rib Side Works, 28 Nov 2026.
# Run:  blender -b -P render_cle_elum.py -- <RSW folder> <out_dir> [samples]
#   For each building it exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87),
#   scales back to full size in metres, and renders two 1920x1080 stills.
#   env SHOTS=depot,substation picks buildings; an existing picture is skipped, so a stopped run carries on.
#   Uses the GPU (OptiX/CUDA) when there is one.
import bpy, sys, os, math, shutil, subprocess, glob
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
RSW, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
SCALE = 87.0
FT = 0.3048
STN = os.path.join(RSW, "export", "Stations", "Washington", "South Cle Elum", "OpenSCAD")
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
    "walls": ("#BDBDB6", 0.7, 0), "stucco": ("#D8CDB2", 0.85, 0), "brick": ("#8E4A36", 0.85, 0),
    "stone": ("#9A8F7E", 0.8, 0), "trim": ("#55585A", 0.5, 0), "roof": ("#4E4A46", 0.8, 0),
    "glass": ("#3F5866", 0.05, 0), "doors": ("#4A2E1C", 0.5, 0), "foundation": ("#A8A398", 0.9, 0),
    "platform": ("#8E8A84", 0.9, 0), "chimney": ("#8E4A36", 0.85, 0), "sash": ("#55585A", 0.4, 0),
    # roundhouse and turntable (South_Cle_Elum_Roundhouse.scad)
    "concrete": ("#B3AEA2", 0.9, 0), "rail": ("#5A4A40", 0.5, 0.6), "ties": ("#4A3A2C", 0.9, 0),
    "ballast": ("#77736B", 1.0, 0), "floor": ("#4F4B46", 1.0, 0), "ground": ("#6A6354", 1.0, 0),
}
SUB = {"brick": "#9A4B35", "chimney": "#9A4B35", "trim": "#4C4F4F", "sash": "#3B3D3C", "doors": "#5B4128"}

# building key, file, x offset (ft) in the yard, per-building colour overrides, shots[, OpenSCAD -D settings]
# shots: (name, camera ft, target ft, lens). Track side is +y; the main line runs along y = 50 ft.
BUILD = [
    ("depot", "South_Cle_Elum_Depot.scad", 0, {}, [
        ("Depot - track side", (150, 140, 14), (66, 12, 10), 35),
        ("Depot - town side and kitchen addition", (-40, -90, 18), (60, 10, 8), 32)]),
    ("substation", "South_Cle_Elum_Substation.scad", 260, {}, [
        ("Substation No. 24 - spur doors (west)", (-90, 120, 12), (40, 10, 16), 30),
        ("Substation No. 24 - north-east", (190, -110, 30), (60, -5, 14), 30)]),
    ("freighthouse", "South_Cle_Elum_Freight_House.scad", 180, {}, [
        ("Standard freight house - track side", (95, 90, 10), (24, 12, 9), 32)]),
    ("bunkhouse", "South_Cle_Elum_Bunkhouse.scad", 0, {}, [
        ("Bunkhouse - front porch and wing (east)", (115, -30, 6), (35, 30, 13), 30),
        ("Bunkhouse - wing facade (north-east)", (120, 125, 8), (25, 45, 12), 30)]),
    ("bungalow", "South_Cle_Elum_Operator_Bungalow.scad", 0,
        {"walls": "#8C3A2B", "trim": "#E4DCC8", "roof": "#5E463A", "sash": "#E4DCC8", "doors": "#5A3A22"}, [
        ("Operator's bungalow - railbed side", (62, 74, 12), (16, 14, 10), 32),
        ("Operator's bungalow - street side and back porch", (-48, -62, 16), (16, 10, 10), 32),
        ("Operator's bungalow - front porch", (34, 62, 7), (20, 26, 9), 30)]),
    ("coalshed", "South_Cle_Elum_Coal_Ice_Shed.scad", 0, {}, [
        ("Coal and ice shed - railbed side", (34, 48, 9), (9, 5, 5), 35),
        ("Coal and ice shed - south-west", (-22, -30, 13), (9, 5, 5), 35)]),
    ("oilhouse", "South_Cle_Elum_Oil_House.scad", 0,
        {"roof": "#6E7173", "doors": "#3E3A36"}, [
        ("Oil house - spur side", (62, 72, 14), (19, 8, 6), 32),
        ("Oil house - open shed (east)", (80, -42, 16), (28, 8, 6), 32)]),
    # roundhouse file: origin = turntable centre, x east, y north; no main line in the picture,
    # SITE=true adds the cinder yard pad with the pits cut into it
    ("roundhouse", "South_Cle_Elum_Roundhouse.scad", 0, {}, [
        ("Roundhouse and turntable - from the leads", (95, -70, 48), (-60, 70, 8), 26),
        ("Roundhouse - stall doors across the turntable", (22, 40, 11), (-72, 66, 9), 30),
        ("Roundhouse - outer wall and boiler room", (-265, -45, 32), (-150, 60, 12), 30)],
        {"OPEN_DOORS": "[3,6]", "SITE": "true"}),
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
    todo = [s for s in shots if not os.path.exists(os.path.join(OUT, f"South Cle Elum - {s[0]}.png"))]
    if not todo: print("skip", key, flush=True); continue
    stl_dir = os.path.join(OUT, "_stl", key); os.makedirs(stl_dir, exist_ok=True)
    src = os.path.join(STN, fn)
    cols = dict(PAINT)                                   # overrides change the colour only
    for k, v in list((SUB if key == "substation" else {}).items()) + list(over.items()):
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
        bpy.ops.object.shade_flat()

    # ground, main line along the track side (y = 50 ft for the depot; the others sit further back)
    grass = mat("grass", "#6E6A4C", 0.95); ballast = mat("ballast", "#77736B", 1.0)
    tie = mat("tie", "#4A3A2C", 0.9); rail = mat("rail", "#5A4A40", 0.5, 0.6)
    g = slab("ground", -400, -400, 400, 400, -0.30, -0.02, grass)
    if key == "roundhouse":                              # the yard pad replaces the grass round the pits
        bpy.ops.mesh.primitive_cylinder_add(vertices=180, radius=231 * FT, depth=2, location=(0, 0, 0))
        cut = bpy.context.object; cut.hide_render = True
        bo = g.modifiers.new("pad", "BOOLEAN"); bo.operation = "DIFFERENCE"; bo.object = cut
        bpy.context.view_layer.objects.active = g; bpy.ops.object.modifier_apply(modifier="pad")
        bpy.data.objects.remove(cut)
    if key != "roundhouse":                              # main line along the track side
        TY = (50 if key == "depot" else 95) * FT
        slab("ballast", -400, TY - 1.8, 400, TY + 1.8, -0.30, 0.05, ballast)
        bpy.ops.mesh.primitive_cube_add(); t = bpy.context.object; t.name = "ties"
        t.location = (-399, TY, 0.12); t.scale = (0.11, 1.3, 0.09); t.data.materials.append(tie)
        a = t.modifiers.new("arr", "ARRAY"); a.count = 1290; a.use_relative_offset = False; a.use_constant_offset = True
        a.constant_offset_displace = (0.62, 0, 0)
        for g in (-0.7175, 0.7175): slab("rail", -400, TY + g - 0.04, 400, TY + g + 0.04, 0.21, 0.37, rail)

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

    for name, c, tgt, lens in todo:
        cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 2000
        el = math.radians(36)   # sun over the camera's shoulder
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(35)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, f"South Cle Elum - {name}.png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)
