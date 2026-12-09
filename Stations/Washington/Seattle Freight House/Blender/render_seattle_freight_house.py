# Review renders of the Milwaukee Road Seattle freight house (Rib Side Works, 9 Dec 2026).
# Made from render_othello.py; kept separate so the two can change on their own.
# Run:  blender -b -P render_seattle_freight_house.py -- <site folder> <out_dir> [samples]
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87), scales back to full size
#   and renders 1920x1080 stills. env SHOTS=full,short picks builds; an existing picture is skipped.
import bpy, sys, os, math, shutil, subprocess
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
SITE, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
SCALE = 87.0
FT = 0.3048
SRC = os.path.join(SITE, "OpenSCAD", "Seattle_Freight_House.scad")
os.makedirs(OUT, exist_ok=True)

def find_openscad():
    for p in [shutil.which("openscad.com"), shutil.which("openscad"),
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
              r"C:\Program Files (x86)\OpenSCAD\openscad.com", r"C:\Program Files (x86)\OpenSCAD\openscad.exe"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")
OSC = find_openscad()

# paint -> (colour, roughness, metallic); colours match PAINTS in the .scad file
PAINT = {"brick": ("#8A3B2C", 0.85, 0), "trim": ("#B8B0A0", 0.8, 0), "wood": ("#B39A6A", 0.75, 0),
         "roof": ("#3D3C3A", 0.85, 0), "glass": ("#2E3A40", 0.05, 0), "doors": ("#5B3B25", 0.6, 0),
         "platform": ("#7F786C", 0.9, 0), "floor": ("#9C968A", 0.9, 0), "sign": ("#1D1D1D", 0.5, 0),
         "letters": ("#F0EDE4", 0.5, 0), "skylight": ("#9BA3A6", 0.35, 0.6),
         "plaster": ("#E4DCC8", 0.9, 0), "woodwork": ("#6E4A2C", 0.55, 0), "posts": ("#A08156", 0.8, 0),
         "steel": ("#3A3B3C", 0.45, 0.6), "vault": ("#7C7A74", 0.8, 0), "freight": ("#B08F5E", 0.85, 0)}

# build key, OpenSCAD -D settings, shots (name, camera ft, target ft, lens).
# x along the building (0 = office front), y = 0 team side (Utah St), track side +y, track at y = 94.
BUILD = [
    ("short", {"BAYS": "6"}, [
        ("Track side from the street end", (-70, 190, 30), (95, 40, 14), 32),
        ("Team side and office front", (-95, -120, 22), (80, 20, 16), 30),
        ("Office front and FREIGHT STATION sign", (-75, 15, 12), (0, 40, 18), 35),
        ("Roof sign and skylights from above", (300, -90, 120), (170, 46, 22), 35),
        ("Track side doors and platform", (200, 118, 7), (140, 80, 9), 28)]),
    ("open", {"BAYS": "6", "ROOFS": "false"}, [
        ("Interior - roofs off from above", (-60, -110, 150), (95, 40, 6), 30),
        ("Interior - office second floor", (-30, 90, 85), (32, 40, 17), 30)]),
    ("ground", {"BAYS": "6", "ROOFS": "false", "UPPER": "false"}, [
        ("Interior - office first floor and freight room", (-35, 100, 70), (40, 38, 4), 30)]),
    ("inside", {"BAYS": "6"}, [
        ("Interior - in the frame shed", (226, 74, 9.5), (130, 25, 13), 22)]),
    ("full", {"BAYS": "27"}, [
        ("Full 660 ft prototype from the air", (-160, -260, 230), (330, 40, 0), 28)]),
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
for key, defs_d, shots in BUILD:
    if only and key not in only.split(","): continue
    todo = [s for s in shots if not os.path.exists(os.path.join(OUT, f"Seattle Freight House - {s[0]}.png"))]
    if not todo: print("skip", key, flush=True); continue
    defs = []
    for k, v in defs_d.items(): defs += ["-D", f"{k}={v}"]
    stl_dir = os.path.join(OUT, "_stl", key); os.makedirs(stl_dir, exist_ok=True)
    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    s = 0.001 * SCALE
    for p, (col, rough, metal) in PAINT.items():
        stl = os.path.join(stl_dir, p + ".stl")
        if not os.path.exists(stl):
            r = subprocess.run([OSC, "-D", f'PAINT="{p}"', "-D", f"SCALE={SCALE}"] + defs + ["-o", stl, SRC],
                               capture_output=True, text=True)
            if r.returncode != 0 and "empty" not in (r.stderr or "").lower(): print(p, r.stderr[-400:], flush=True)
        if not os.path.exists(stl) or os.path.getsize(stl) < 200: continue
        bpy.ops.wm.stl_import(filepath=stl)
        o = bpy.context.selected_objects[0]; o.name = p
        o.scale = (s, s, s); o.data.materials.append(mat(p, col, rough, metal))
        bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
        bpy.ops.object.shade_flat()

    # ground (paved yard), driveway on the team side, house track along the track side
    yard = mat("yard", "#6F6B63", 0.95); ballast = mat("ballast", "#5F5B54", 1.0)
    tie = mat("tie", "#4A3A2C", 0.9); rail = mat("rail", "#5A4A40", 0.5, 0.6)
    slab("ground", -600, -500, 1000, 500, -0.30, -0.02, yard)
    for TYf in (94, 108):
        TY = TYf * FT
        slab("ballast", -60 * FT, TY - 1.8, 1000 * FT, TY + 1.8, -0.30, 0.03, ballast)
        bpy.ops.mesh.primitive_cube_add(); t = bpy.context.object; t.name = "ties"
        t.location = (-60 * FT, TY, 0.1); t.scale = (0.11, 1.3, 0.08); t.data.materials.append(tie)
        a = t.modifiers.new("arr", "ARRAY"); a.count = 520; a.use_relative_offset = False; a.use_constant_offset = True
        a.constant_offset_displace = (0.62, 0, 0)
        for gg in (-0.7175, 0.7175): slab("rail", -60 * FT, TY + gg - 0.04, 1000 * FT, TY + gg + 0.04, 0.18, 0.33, rail)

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

    if key == "inside":                      # lamps under the roof (the shed is closed in)
        for lx in range(130, 240, 20):
            for ly in (20, 55):
                bpy.ops.object.light_add(type="POINT", location=(lx * FT, ly * FT, 19 * FT))
                L = bpy.context.object; L.data.energy = 900; L.data.color = (1.0, 0.9, 0.75)
        sc.view_settings.exposure = 0.0
    for name, c, tgt, lens in todo:
        cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 2000
        el = math.radians(36)   # sun over the camera's shoulder
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(35)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, f"Seattle Freight House - {name}.png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)
