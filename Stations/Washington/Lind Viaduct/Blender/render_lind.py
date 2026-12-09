# Review renders of the Milwaukee Road Lind viaduct (Lind_Viaduct.scad, bridge EE194a).
# Rib Side Works, 9 Dec 2026. Own script (adapted from render_tekoa.py; touches no shared script).
# Run:  blender -b -P render_lind.py -- <RSW folder> <out_dir> [samples]
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87), scales back to full size
#   in metres and renders 1920x1080 stills. An existing picture is skipped, so a stopped run carries on.
import bpy, sys, os, math, shutil, subprocess
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
RSW, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
SCALE = 87.0
FT = 0.3048
SRC = os.path.join(RSW, "export", "Stations", "Washington", "Lind Viaduct", "OpenSCAD", "Lind_Viaduct.scad")
os.makedirs(OUT, exist_ok=True)

def find_openscad():
    for p in [shutil.which("openscad.com"), shutil.which("openscad"),
              r"C:\Program Files\OpenSCAD (Nightly)\openscad.com", r"C:\Program Files\OpenSCAD\openscad.com",
              r"C:\Program Files (x86)\OpenSCAD\openscad.com", r"C:\Program Files (x86)\OpenSCAD\openscad.exe"]:
        if p and os.path.exists(p): return p
    sys.exit("OpenSCAD not found")
OSC = find_openscad()

# paint -> (colour, roughness, metallic), as in the .scad PAINTS
PAINT = {"steel": ("#2A2826", 0.55, 0.3), "concrete": ("#B4AEA2", 0.9, 0), "ties": ("#4A3A2C", 0.9, 0),
         "rail": ("#5A4A40", 0.5, 0.6), "earth": ("#A08C68", 0.95, 0)}
RUINS = {"concrete": "#A9A396"}   # weathered

# Model: x along the track from the arcade seat (x = 0) to the far abutment (830); arcade at x < 0;
# T5 tower x 80-140, arched piers at x 200 and 290 with the NP (BNSF) track between them; rail 70 ft up.
# era key, -D settings, colour overrides, shots: (name, camera ft, target ft, lens)
SET = [
    ("railroad", {"ERA": '"railroad"', "LAYOUT": '"crossing"'}, {}, [
        ("Lind viaduct - crossing section, as MPL 6877", (175, 420, 22), (105, 0, 38), 35),
        ("Lind viaduct - from the NP track between the piers", (245, -150, 6), (205, 0, 52), 24),
        ("Lind viaduct - arcaded abutment", (-75, 95, 8), (-35, 0, 36), 28)]),
    ("full", {"ERA": '"railroad"', "LAYOUT": '"full"'}, {}, [
        ("Lind viaduct - all 13 spans", (420, 1150, 70), (380, 0, 35), 35)]),
    ("ruins", {"ERA": '"ruins"', "LAYOUT": '"crossing"'}, RUINS, [
        ("Lind viaduct - remains today beside the BNSF", (330, -230, 7), (70, 0, 30), 28)]),
]
# ground profile along x (ft): coulee floor at the crossing, rising to the far abutment (as GROUND in the .scad)
PROFILE = [(-900, 0), (290, 0), (350, 6), (470, 16), (590, 26), (710, 36), (830, 56), (1400, 60)]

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

    # dry Lind coulee ground (sagebrush), NP / BNSF main line between the piers (one track; two in the ruins era)
    grass = mat("ground", "#9A8F6A", 0.95); ballast = mat("ballast", "#6E665C", 0.9)
    steelr = mat("NP rail", "#4A3E36", 0.5, 0.6); tie = mat("NP ties", "#3C3026", 0.9)
    import bmesh
    me = bpy.data.meshes.new("ground"); bm = bmesh.new()
    rows = []
    for x, z in PROFILE:
        rows.append([bm.verts.new((x * FT, y * FT, z * FT - 0.03)) for y in (-900, 900)])
    for r0, r1 in zip(rows, rows[1:]): bm.faces.new((r0[0], r1[0], r1[1], r0[1]))
    bm.to_mesh(me); bm.free(); g = bpy.data.objects.new("ground", me); sc.collection.objects.link(g); me.materials.append(grass)
    tracks = [245] if key != "ruins" else [236, 254]
    for xc in tracks:
        slab("NP ballast %d" % xc, (xc - 6) * FT, -900 * FT, (xc + 6) * FT, 900 * FT, -0.03, 0.12, ballast)
        slab("NP ties %d" % xc, (xc - 4.25) * FT, -900 * FT, (xc + 4.25) * FT, 900 * FT, 0.12, 0.24, tie)
        for s in (-1, 1):
            slab("NP rail", (xc + s * 2.4 - 0.12) * FT, -900 * FT, (xc + s * 2.4 + 0.12) * FT, 900 * FT, 0.12, 0.30, steelr)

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
        el = math.radians(38)
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(40)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, name + ".png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)
