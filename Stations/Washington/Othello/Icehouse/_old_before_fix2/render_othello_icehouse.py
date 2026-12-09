# Review renders of the Milwaukee Road Othello, Wash. icehouse and icing platform (Rib Side Works, 9 Dec 2026).
# Made from render_othello.py (Othello depot); kept separate so the two can change on their own.
# Run:  blender -b -P render_othello_icehouse.py -- <RSW folder> <out_dir> [samples]
#   Exports one STL per paint from OpenSCAD (-D PAINT="<name>", SCALE 87), scales back to full size
#   in metres and renders 1920x1080 stills. An existing picture is skipped, so a stopped run carries on.
import bpy, sys, os, math, shutil, subprocess, glob
from mathutils import Vector

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else sys.argv[1:]
RSW, OUT = argv[0], argv[1]
SAMPLES = int(argv[2]) if len(argv) > 2 else 64
SCALE = 87.0
FT = 0.3048
STN = os.path.join(RSW, "export", "Stations", "Washington", "Othello", "Icehouse", "OpenSCAD")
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
    "walls": ("#7A3B2A", 0.85, 0), "trim": ("#D8CFB8", 0.6, 0), "roof": ("#4B4946", 0.8, 0),
    "doors": ("#6A3326", 0.7, 0), "foundation": ("#A8A398", 0.9, 0), "timber": ("#6E5A46", 0.9, 0),
    "platform": ("#8A7660", 0.9, 0), "iron": ("#2B2B2B", 0.45, 0.5),
}
TRACK_Y = 56   # icing track centre line, ft (TRK in the .scad)
# shots: (name, camera ft, target ft, lens). x along the icing track, x = 0 west end, track side +y.
SHOTS = [
    ("Icehouse - track side and icing platform", (-95, 150, 26), (50, 40, 14), 30),
    ("Icehouse - back side and west shed", (-80, -95, 32), (40, 18, 14), 30),
    ("Icehouse - along the icing deck", (172, 51.5, 20), (40, 46, 16), 28),
    ("Icehouse - from above", (175, 190, 110), (50, 30, 8), 32),
    # interior (added 9 Dec 2026): cutaways; the 6th item is the OpenSCAD -D settings for that build
    ("Icehouse - cutaway from above, ice rooms", (-70, 150, 135), (50, 20, 6), 28, {"ROOF": "false"}),
    ("Icehouse - cutaway, ice rooms from the track side", (62, 118, 30), (50, 22, 10), 24, {"OPEN": "true"}),
]
for p_, c_ in (("lining", ("#A88B66", 0.85, 0)), ("ice", ("#BFD8E0", 0.15, 0)), ("sawdust", ("#B08D57", 1.0, 0))):
    PAINT[p_] = c_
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

def build_and_render(key, defs, todo):
    dl = [x for k, v in defs.items() for x in ("-D", f"{k}={v}")]
    stl_dir = os.path.join(OUT, "_stl", key); os.makedirs(stl_dir, exist_ok=True)
    src = os.path.join(STN, "Othello_Icehouse.scad")
    bpy.ops.wm.read_factory_settings(use_empty=True); sc = bpy.context.scene
    s = 0.001 * SCALE
    for p, (col, rough, metal) in PAINT.items():
        stl = os.path.join(stl_dir, p + ".stl")
        if not os.path.exists(stl):
            r = subprocess.run([OSC, "-D", f'PAINT="{p}"', "-D", f"SCALE={SCALE}"] + dl + ["-o", stl, src],
                               env=ENV, capture_output=True, text=True)
            if r.returncode != 0: print(p, r.stderr[-400:], flush=True)
        if not os.path.exists(stl) or os.path.getsize(stl) < 200: continue
        bpy.ops.wm.stl_import(filepath=stl)
        o = bpy.context.selected_objects[0]; o.name = p
        o.scale = (s, s, s); o.data.materials.append(mat(p, col, rough, metal))
        bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
        bpy.ops.object.shade_flat()

    grass = mat("grass", "#8A8060", 0.95); ballast = mat("ballast", "#77736B", 1.0)
    tie = mat("tie", "#4A3A2C", 0.9); rail = mat("rail", "#5A4A40", 0.5, 0.6)
    slab("ground", -400, -400, 400, 400, -0.30, -0.02, grass)
    for TYf in (TRACK_Y, TRACK_Y + 14):          # icing track and a yard track beyond it
        TY = TYf * FT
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
    sc.view_settings.exposure = -1.0

    for name, c, tgt, lens, *_ in todo:
        cam.location = Vector(c) * FT; aim(cam, Vector(tgt) * FT); cam.data.lens = lens; cam.data.clip_end = 2000
        el = math.radians(36)   # sun over the camera's shoulder
        az = math.atan2(c[1] - tgt[1], c[0] - tgt[0]) + math.radians(35)
        sun.rotation_euler = Vector((-math.cos(az) * math.cos(el), -math.sin(az) * math.cos(el), -math.sin(el))).to_track_quat("-Z", "Y").to_euler()
        sky.sun_elevation = el; sky.sun_rotation = az + math.pi / 2
        sc.render.filepath = os.path.join(OUT, f"Othello - {name}.png")
        bpy.ops.render.render(write_still=True)
        print("DONE", name, flush=True)


groups = {}
for sh in SHOTS:
    if os.path.exists(os.path.join(OUT, f"Othello - {sh[0]}.png")): continue
    defs = sh[4] if len(sh) > 4 else {}
    key = "_".join(f"{k}{v}" for k, v in sorted(defs.items())) or "base"
    groups.setdefault(key, (defs, []))[1].append(sh)
if not groups: print("all done")
for key, (defs, todo) in groups.items(): build_and_render(key, defs, todo)
