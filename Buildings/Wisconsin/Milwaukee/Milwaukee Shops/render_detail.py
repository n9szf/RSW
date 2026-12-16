"""
Rib Side Works - Milwaukee Shops: render ONE detailed building (aurora / Blender).

    blender -b -P render_detail.py -- --scad "<folder>/<file>_detail.scad" --name LD-1
        [--era 1947] [--samples 128] [--res 1920x1080] [--gpu] [--out DIR] [--holes x,y,r;...]

Exports each part twice with OpenSCAD (exterior: INTERIOR=false; cutaway:
INTERIOR=true), then renders
    <name>_<era>_exterior.png   3/4 view from the south-west
    <name>_<era>_exterior2.png  3/4 view from the north-east
    <name>_<era>_cutaway.png    roof and smoke jacks left off, looking down inside
The camera is framed on the building's own bounding box. Pictures are saved
one by one, so a stopped job keeps what it finished.
"""
import bpy, sys, os, glob, shutil, subprocess, time, math, argparse
from mathutils import Vector

FT = 0.3048
PARTS = {
    "brick":   ((0.42, 0.24, 0.16), 0.85, 0.0),
    "cream":   ((0.60, 0.52, 0.38), 0.85, 0.0),
    "steel":   ((0.33, 0.35, 0.36), 0.60, 0.3),
    "blue":    ((0.45, 0.60, 0.72), 0.60, 0.2),
    "concrete":((0.62, 0.60, 0.56), 0.90, 0.0),
    "cars":    ((0.75, 0.33, 0.08), 0.60, 0.1),    # Milwaukee orange units / brown cars
    "roof":    ((0.07, 0.07, 0.07), 0.80, 0.0),
    "glass":   ((0.20, 0.25, 0.27), 0.12, 0.0),
    "track":   ((0.14, 0.11, 0.09), 0.70, 0.4),
    "stacks":  ((0.10, 0.10, 0.10), 0.80, 0.2),
    "wood":    ((0.30, 0.22, 0.14), 0.85, 0.0),    # rev 10: turntable decks, plank screens
    "green":   ((0.16, 0.30, 0.18), 0.70, 0.0),    # rev 10: turntable cab roofs
    "water":   ((0.08, 0.12, 0.11), 0.05, 0.0),    # rev 10: flooded turntable pit (1970 on)
    "loco":    ((0.045, 0.043, 0.040), 0.55, 0.2), # rev 10: steam locomotives (engine black)
}

BACKEND = []
def pick_backend(osc):
    """Use the Manifold backend when this OpenSCAD has it (nightly): much faster on big unions."""
    global BACKEND
    try:
        h = subprocess.run([osc, "--help"], capture_output=True, text=True)
        if "manifold" in (h.stdout + h.stderr).lower(): BACKEND = ["--backend=manifold"]
    except Exception: pass

def log(m): print("[render_detail] " + m, flush=True)

def args():
    argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    p = argparse.ArgumentParser()
    p.add_argument("--scad", required=True); p.add_argument("--name", required=True)
    p.add_argument("--era", type=int, default=1947); p.add_argument("--samples", type=int, default=128)
    p.add_argument("--res", default="1920x1080"); p.add_argument("--gpu", action="store_true")
    p.add_argument("--out", default="."); p.add_argument("--holes", default="")
    p.add_argument("--views", default="exterior,exterior2,cutaway")
    return p.parse_args(argv)

def export(a, interior):
    d = os.path.join(a.out, "_stl", f"{a.name}_{a.era}_{'int' if interior else 'ext'}")
    os.makedirs(d, exist_ok=True)
    osc = shutil.which("openscad") or "openscad"; pick_backend(osc)
    for part in PARTS:
        out = os.path.join(d, part + ".stl")
        if os.path.exists(out) or os.path.exists(out + ".empty"): continue
        t = time.time()
        r = subprocess.run([osc, *BACKEND, "-o", out, "-D", f'PART="{part}"', "-D", f"ERA={a.era}",
                            "-D", f"INTERIOR={'true' if interior else 'false'}", a.scad], capture_output=True, text=True)
        if not os.path.exists(out) or os.path.getsize(out) < 200:
            open(out + ".empty", "w").write((r.stderr or "")[-400:])
            if os.path.exists(out): os.remove(out)
            log(f"  {part}: empty"); continue
        log(f"  {part}: {os.path.getsize(out)//1024} KB in {time.time()-t:.0f} s")
    return d

def mat(name, rgb, rough, metal):
    m = bpy.data.materials.new("RSW_" + name); m.use_nodes = True
    b = m.node_tree.nodes.get("Principled BSDF")
    b.inputs["Base Color"].default_value = (*rgb, 1); b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    return m

def import_stl(path):
    before = set(bpy.data.objects)
    if hasattr(bpy.ops.wm, "stl_import"): bpy.ops.wm.stl_import(filepath=path)
    else: bpy.ops.import_mesh.stl(filepath=path)
    new = [o for o in bpy.data.objects if o not in before]
    return new[0] if new else None

def scene(a, d, skip=()):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene; obs = []
    for part, (rgb, rough, metal) in PARTS.items():
        p = os.path.join(d, part + ".stl")
        if part in skip or not os.path.exists(p): continue
        ob = import_stl(p); ob.name = part; ob.scale = (FT, FT, FT)
        ob.data.materials.clear(); ob.data.materials.append(mat(part, rgb, rough, metal)); obs.append(ob)
    bpy.context.view_layer.update()
    lo = Vector((1e9, 1e9, 1e9)); hi = -lo
    for ob in obs:
        if ob.name in ("track",): continue
        for c in ob.bound_box:
            w = ob.matrix_world @ Vector(c)
            lo = Vector(map(min, lo, w)); hi = Vector(map(max, hi, w))
    # ground: cinder apron, with turntable pit holes
    ctr = (lo + hi) / 2; size = max(hi.x - lo.x, hi.y - lo.y) * 40 + 4000   # wide enough to reach the horizon
    bpy.ops.mesh.primitive_plane_add(size=size, location=(ctr.x, ctr.y, -0.01))
    g = bpy.context.active_object; g.name = "ground"
    g.data.materials.append(mat("ground", (0.16, 0.15, 0.13), 0.95, 0.0))
    for h in [x for x in a.holes.split(";") if x]:
        hx, hy, hr = [float(v) for v in h.split(",")]
        bpy.ops.mesh.primitive_cylinder_add(radius=hr*FT, depth=10, location=(hx*FT, hy*FT, 0), vertices=96)
        cyl = bpy.context.active_object
        m = g.modifiers.new("pit", "BOOLEAN"); m.operation = "DIFFERENCE"; m.object = cyl
        bpy.context.view_layer.objects.active = g; bpy.ops.object.modifier_apply(modifier="pit")
        bpy.data.objects.remove(cyl)
    bpy.ops.mesh.primitive_plane_add(size=size, location=(ctr.x, ctr.y, -2.5))
    bpy.context.active_object.data.materials.append(mat("under", (0.15, 0.14, 0.12), 0.95, 0.0))
    # sky and sun
    w = bpy.data.worlds.new("sky"); sc.world = w; w.use_nodes = True
    nt = w.node_tree; bg = nt.nodes["Background"]; sky = nt.nodes.new("ShaderNodeTexSky")
    try: sky.sky_type = "NISHITA"
    except Exception: pass
    if hasattr(sky, "sun_disc"): sky.sun_disc = False
    nt.links.new(sky.outputs["Color"], bg.inputs["Color"]); bg.inputs["Strength"].default_value = 0.15
    sun = bpy.data.objects.new("Sun", bpy.data.lights.new("Sun", "SUN"))
    sun.data.energy = 3.5; sun.data.color = (1.0, 0.94, 0.85); sun.data.angle = math.radians(2); sun.rotation_euler = (math.radians(48), 0, math.radians(30))
    sc.collection.objects.link(sun)
    sc.render.engine = "CYCLES"; sc.cycles.device = "CPU"
    if a.gpu:
        try:
            pr = bpy.context.preferences.addons["cycles"].preferences
            for kind in ("OPTIX", "CUDA"):
                try:
                    pr.compute_device_type = kind; pr.get_devices()
                    if any(dv.type == kind for dv in pr.devices): break
                except Exception: pass
            for dv in pr.devices: dv.use = (dv.type != "CPU")
            sc.cycles.device = "GPU"
        except Exception as e: log("GPU not available: %s" % e)
    rx, ry = map(int, a.res.lower().split("x"))
    sc.render.resolution_x, sc.render.resolution_y = rx, ry
    sc.cycles.samples = a.samples
    try: sc.cycles.use_denoising = True
    except Exception: pass
    vts = [i.identifier for i in sc.view_settings.bl_rna.properties["view_transform"].enum_items]
    for vt in ("AgX", "Filmic"):
        if vt in vts: sc.view_settings.view_transform = vt; break
    return sc, lo, hi

def camera(sc, lo, hi, az, el, lens=35, tight=1.0):
    ctr = (lo + hi) / 2; ctr.z = (hi.z - lo.z) * 0.25
    rad = (hi - lo).length / 2
    fov = 2 * math.atan(36 / (2 * lens)) * 0.5625    # vertical fov at 16:9
    dist = rad / math.sin(fov / 2) * 0.62 * tight
    v = Vector((math.cos(math.radians(el)) * math.cos(math.radians(az)),
                math.cos(math.radians(el)) * math.sin(math.radians(az)), math.sin(math.radians(el))))
    cam = bpy.data.objects.new("cam", bpy.data.cameras.new("cam")); sc.collection.objects.link(cam)
    cam.location = ctr + v * dist
    cam.rotation_euler = (ctr - cam.location).to_track_quat("-Z", "Y").to_euler()
    cam.data.lens = lens; cam.data.clip_end = 50000; sc.camera = cam

def render(sc, path):
    if os.path.exists(path): log("  have " + os.path.basename(path)); return
    sc.render.filepath = path; t = time.time()
    bpy.ops.render.render(write_still=True); log(f"  saved {os.path.basename(path)} ({time.time()-t:.0f} s)")

def main():
    a = args(); t0 = time.time(); views = a.views.split(",")
    os.makedirs(a.out, exist_ok=True)
    log(f"{a.name} {a.era}: exporting")
    if "exterior" in views or "exterior2" in views:
        d = export(a, False); sc, lo, hi = scene(a, d)
        if "exterior" in views:
            camera(sc, lo, hi, 225, 28); render(sc, os.path.join(a.out, f"{a.name}_{a.era}_exterior.png"))
        if "exterior2" in views:
            camera(sc, lo, hi, 50, 22); render(sc, os.path.join(a.out, f"{a.name}_{a.era}_exterior2.png"))
    if "cutaway" in views:
        d = export(a, True); sc, lo, hi = scene(a, d, skip=("roof", "stacks"))
        camera(sc, lo, hi, 210, 50, tight=0.85); render(sc, os.path.join(a.out, f"{a.name}_{a.era}_cutaway.png"))
    log(f"{a.name} done in {(time.time()-t0)/60:.1f} min")

main()
