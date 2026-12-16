"""
Rib Side Works - Milwaukee Road Shops (Menomonee Valley) renderer.

Run from Blender in background mode (the .bat does this):
    blender -b -P render_shops.py -- [--test] [--views a,b] [--res 3840x2160] [--samples 128]

What it does
  1. Finds OpenSCAD (Nightly preferred) and exports each PART of
     milwaukee_shops.scad (next to this script) to STL in .\\_stl
  2. Imports the parts, scales prototype feet to metres, and gives each
     part its own material (Cream City brick, steel+glass, tar roofs ...)
  3. Renders each camera view and SAVES EACH PICTURE AS SOON AS IT IS DONE
     to .\\Renders\\Shops\\Milwaukee_Shops_<view>.png
  4. Writes DONE - Milwaukee Shops renders.txt with start/finish times.

--test : 960x540, 16 samples, first two views only (quick camera check)
--engine eevee : render in EEVEE (the movie engine) instead of Cycles
--clean : plain colours, no grime (the .glb export always uses plain colours)
--outdir / --tag : where the pictures go and a suffix for their names

rev 10 (15 Dec 2026): procedural grime on every material from grime.py, by era
(1947 working soot; 1975 faded, rust, weeds, boarded and broken panes).
"""
import bpy, sys, os, glob, shutil, subprocess, time, math, argparse
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
SCAD = os.path.join(HERE, "milwaukee_shops.scad")
STL_DIR = os.path.join(HERE, "_stl")
OUT_DIR = os.path.join(HERE, "Renders", "Shops")
FT = 0.3048
TITLE = "Milwaukee Road Shops, Menomonee Valley - {era}, layout rev 10 grime (DNR outlines, 1944 plan track and buildings, 1975 map; detailed LD-1, LD-3, LD-34..37, RH-2, CD-9, 25, 50, 70, 76)"

PARTS = {  # part -> (base colour RGB, roughness, metallic, transmission)
    "ground":  ((0.20, 0.19, 0.17), 0.95, 0.0, 0.0),   # cinders
    "brick":   ((0.42, 0.24, 0.16), 0.85, 0.0, 0.0),   # red-brown common brick (car side)
    "cream":   ((0.60, 0.52, 0.38), 0.85, 0.0, 0.0),   # Cream City brick, smoke-darkened (loco side, detail models)
    "steel":   ((0.33, 0.35, 0.36), 0.60, 0.3, 0.0),   # painted steel siding
    "concrete":((0.58, 0.56, 0.52), 0.90, 0.0, 0.0),   # 1910 Sanborn concrete buildings + shop floors
    "cars":    ((0.33, 0.15, 0.09), 0.70, 0.1, 0.0),   # box cars, coaches, locomotives (interiors)
    "roof":    ((0.07, 0.07, 0.07), 0.80, 0.0, 0.0),   # tar / composition roofing
    "glass":   ((0.25, 0.30, 0.32), 0.15, 0.0, 0.0),   # dirty factory sash
    "track":   ((0.30, 0.28, 0.27), 0.45, 0.8, 0.0),   # rails (rev 9 track)
    "ties":    ((0.16, 0.12, 0.09), 0.90, 0.0, 0.0),   # creosoted ties
    "ballast": ((0.27, 0.25, 0.23), 0.95, 0.0, 0.0),   # cinder / stone ballast
    "stacks":  ((0.36, 0.30, 0.25), 0.90, 0.0, 0.0),
    "water":   ((0.08, 0.12, 0.11), 0.05, 0.0, 0.0),
    "viaduct": ((0.45, 0.45, 0.43), 0.80, 0.0, 0.0),
    "wood":    ((0.30, 0.22, 0.14), 0.85, 0.0, 0.0),   # rev 10: turntable decks, plank screens
    "green":   ((0.16, 0.30, 0.18), 0.70, 0.0, 0.0),   # rev 10: turntable cab roofs
    "loco":    ((0.045, 0.043, 0.040), 0.55, 0.2, 0.0), # rev 10: steam locomotives (engine black)
}

# name: (camera location m, target m, lens mm, ortho_scale or None)
VIEWS = {   # metres; DNR frame: x east (0 = west face of 35th St viaduct), y north (rev 5)
    "aerial_looking_east": ((-1259.8, -406.8, 430), (-316.8, -243.8, 0), 35, None),
    "from_viaduct_west":   ((11, -162.3, 32), (-357.8, -233.6, 0), 30, None),   # on the 35th St viaduct deck
    "car_shops": ((-501.3, -610.6, 110), (-521.8, -223.4, 0), 30, None),
    "eye_level_shops": ((-385.6, -344.4, 1.8), (-518.2, -350.5, 3.0), 28, None),     # rev 9f: along the car transfer pit
    "roundhouses": ((-50.3, -294.7, 75), (-122.0, -85.8, 0), 30, None),
    "plan":                ((-337.3, -335.5, 1500), (-337.3, -335.49, 0), 50, 1150),
    "track_south_loop":    ((-609.6, -716.3, 45.7), (-655.3, -563.9, 0), 35, None),   # rev 9 track close-up
    "track_ladder_rh1":    ((-76.2, -45.7, 36.6), (-167.6, -24.4, 0), 35, None),
    "transfer_table_car":  ((-440.0, -400.0, 40.0), (-493.5, -350.5, 0), 35, None),    # rev 9e
    "transfer_table_loco": ((-91.4, -158.5, 73.2), (-231.6, -158.5, 0), 35, None),   # rev 9f: down the pit from the east
    "wash_rack":           ((9.1, -253.0, 21.3), (-29.9, -213.4, 1.5), 35, None),   # rev 9f: rack moved to x -98 ft
    "ld36_northeast":      ((-91.4, -115.8, 51.8), (-189.0, -189.0, 6.1), 30, None),  # rev 10: rebuilt LD-36 over the loco transfer pit
    "ld36_south":          ((-196.0, -262.0, 38.0), (-189.6, -205.0, 8.0), 30, None), # rev 10: aisle, annex and the 150 ft chimney
    "turntable_rh1":       ((-182.9, -36.6, 27.4), (-211.2, -60.0, 0.0), 35, None),   # rev 10: turntable deck, cab, power arch
}

BACKEND = []
def pick_backend(osc):
    """Use the Manifold backend when this OpenSCAD has it (nightly): much faster on big unions."""
    global BACKEND
    try:
        h = subprocess.run([osc, "--help"], capture_output=True, text=True)
        if "manifold" in (h.stdout + h.stderr).lower(): BACKEND = ["--backend=manifold"]
    except Exception: pass

def log(msg):
    print("[render_shops] " + msg, flush=True)

def args():
    argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    p = argparse.ArgumentParser()
    p.add_argument("--test", action="store_true")
    p.add_argument("--views", default="")
    p.add_argument("--res", default="3840x2160")
    p.add_argument("--samples", type=int, default=128)
    p.add_argument("--gpu", action="store_true", help="render on the GPU (aurora: CUDA)")
    p.add_argument("--era", type=int, default=1947)
    p.add_argument("--interior", action="store_true", help="hollow buildings with interiors (buildings/*.scad)")
    p.add_argument("--glb", default="", help="also write the site as a .glb (metres, Y up) to this path")
    p.add_argument("--glb_skip", default="", help="parts left out of the .glb, comma list (e.g. ties)")
    p.add_argument("--draco", action="store_true", help="Draco-compress the .glb")
    p.add_argument("--engine", default="cycles", choices=["cycles", "eevee"])
    p.add_argument("--clean", action="store_true", help="no grime, plain colours")
    p.add_argument("--outdir", default="", help="picture folder (default Renders/Shops)")
    p.add_argument("--tag", default="", help="suffix for picture names")
    return p.parse_args(argv)

def find_openscad():
    cands = []
    for pat in [r"C:\Program Files\OpenSCAD (Nightly)\openscad.exe",
                r"C:\Program Files\OpenSCAD*\openscad.exe",
                r"C:\Program Files (x86)\OpenSCAD*\openscad.exe",
                "/Applications/OpenSCAD*.app/Contents/MacOS/OpenSCAD"]:
        cands += sorted(glob.glob(pat))
    w = shutil.which("openscad")
    if w: cands.append(w)
    if not cands:
        raise SystemExit("OpenSCAD not found - install it or put it on PATH")
    log("OpenSCAD: " + cands[0])
    return cands[0]

ERA = 1947
INTERIOR = False
def export_parts(osc):
    global STL_DIR
    STL_DIR = os.path.join(HERE, f"_stl_{ERA}{'_int' if INTERIOR else ''}")
    os.makedirs(STL_DIR, exist_ok=True)
    env = dict(os.environ)
    lib = os.path.normpath(os.path.join(HERE, "..", "..", "libraries"))
    if os.path.isdir(lib): env["OPENSCADPATH"] = lib
    for part in PARTS:
        out = os.path.join(STL_DIR, part + ".stl")
        if os.path.exists(out) and os.path.getmtime(out) > os.path.getmtime(SCAD):
            log(f"  {part}: up to date"); continue
        log(f"  exporting {part} ...")
        r = subprocess.run([osc, *BACKEND, "-o", out, "-D", f'PART="{part}"', "-D", f"ERA={ERA}",
                            "-D", f"INTERIOR={'true' if INTERIOR else 'false'}", SCAD],
                           env=env, capture_output=True, text=True)
        if r.returncode != 0 and "top level object is empty" in (r.stderr + r.stdout):
            log(f"  {part}: empty for this era/setting - skipped")
            if os.path.exists(out): os.remove(out)
            continue
        if r.returncode != 0 or not os.path.exists(out):
            log(r.stderr[-800:]); raise SystemExit(f"OpenSCAD failed on {part}")


# ---------------------------------------------------------------- grime (rev 10, 15 Dec 2026)
# "It was a shop: very dirty."  The grime itself lives in grime.py next to this
# script (also used by render_shops_movie.py): soot darkest high up and under
# eaves, streaks, splash band, brick coursing, oily cinders; 1975 faded with
# rust, weeds and broken / boarded / painted panes.
sys.path.insert(0, HERE)
import grime

GRIME_ON = True
def material(name, rgb, rough, metal, trans):
    if GRIME_ON:
        return grime.grime_material(name, rgb, rough, metal, grime.KIND.get(name, "plain"), ERA)
    m = bpy.data.materials.new("RSW_" + name); m.use_nodes = True
    b = m.node_tree.nodes.get("Principled BSDF")
    b.inputs["Base Color"].default_value = (*rgb, 1)
    b.inputs["Roughness"].default_value = rough
    b.inputs["Metallic"].default_value = metal
    return m

def import_stl(path):
    before = set(bpy.data.objects)
    if hasattr(bpy.ops.wm, "stl_import"):
        bpy.ops.wm.stl_import(filepath=path)
    else:
        bpy.ops.import_mesh.stl(filepath=path)
    new = [o for o in bpy.data.objects if o not in before]
    return new[0] if new else None

def build_scene(a):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    for part, (rgb, rough, metal, trans) in PARTS.items():
        path = os.path.join(STL_DIR, part + ".stl")
        if not os.path.exists(path) or os.path.getsize(path) < 200:
            log(f"  skip empty part {part}"); continue
        ob = import_stl(path)
        ob.name = "Shops_" + part
        ob.scale = (FT, FT, FT)
        ob.data.materials.clear(); ob.data.materials.append(material(part, rgb, rough, metal, trans))
        log(f"  imported {part}")
    # sky + sun (late-morning, from the south-east)
    w = bpy.data.worlds.new("RSW_sky"); sc.world = w; w.use_nodes = True
    nt = w.node_tree; bg = nt.nodes["Background"]
    sky = nt.nodes.new("ShaderNodeTexSky")
    try: sky.sky_type = "NISHITA"
    except Exception: pass
    if hasattr(sky, "sun_disc"): sky.sun_disc = False   # the Sun lamp lights the scene
    nt.links.new(sky.outputs["Color"], bg.inputs["Color"]); bg.inputs["Strength"].default_value = 0.12
    sun = bpy.data.objects.new("Sun", bpy.data.lights.new("Sun", "SUN"))
    sun.data.energy = 2.5; sun.rotation_euler = (math.radians(50), 0, math.radians(35))
    sc.collection.objects.link(sun)
    # surrounding valley floor so the horizon is not a void
    bpy.ops.mesh.primitive_plane_add(size=20000, location=(-700, 60, -2.2))
    gp = bpy.context.active_object; gp.name = "Valley_floor"
    gp.data.materials.append(material("valley", (0.16, 0.17, 0.12), 0.95, 0.0, 0.0))
    # render settings
    w_, h_ = (960, 540) if a.test else map(int, a.res.lower().split("x"))
    if a.engine == "eevee":
        for eng in ("BLENDER_EEVEE", "BLENDER_EEVEE_NEXT"):
            try: sc.render.engine = eng; break
            except Exception: pass
        ee = sc.eevee
        for k, v in (("taa_render_samples", 16 if a.test else min(a.samples, 64)),
                     ("use_shadows", True), ("use_raytracing", False),
                     ("shadow_ray_count", 2), ("shadow_step_count", 6),
                     ("fast_gi_method", "GLOBAL_ILLUMINATION"), ("use_fast_gi", True),
                     ("horizon_quality", 0.5), ("fast_gi_distance", 4.0)):
            try: setattr(ee, k, v)
            except Exception: pass
        sun.data.angle = math.radians(1.5)
        log("engine: " + sc.render.engine)
        sc.render.resolution_x, sc.render.resolution_y = w_, h_
        return _finish(sc, a)
    sc.render.engine = "CYCLES"; sc.cycles.device = "CPU"
    if a.gpu:
        try:
            pr = bpy.context.preferences.addons["cycles"].preferences
            for kind in ("OPTIX", "CUDA"):
                try:
                    pr.compute_device_type = kind; pr.get_devices()
                    if any(d.type == kind for d in pr.devices): break
                except Exception: pass
            for d in pr.devices: d.use = (d.type != "CPU")
            sc.cycles.device = "GPU"; log("GPU render: " + pr.compute_device_type)
        except Exception as e:
            log("GPU not available, using CPU: %s" % e)
    sc.render.resolution_x, sc.render.resolution_y = w_, h_
    sc.cycles.samples = 16 if a.test else a.samples
    try: sc.cycles.use_denoising = True
    except Exception: pass
    return _finish(sc, a)

def _finish(sc, a):
    vts = [i.identifier for i in sc.view_settings.bl_rna.properties["view_transform"].enum_items]
    for vt in ("AgX", "Filmic"):
        if vt in vts: sc.view_settings.view_transform = vt; break
    # caption burned into the picture
    sc.render.use_stamp = True
    for f in ("use_stamp_date","use_stamp_time","use_stamp_render_time","use_stamp_frame",
              "use_stamp_scene","use_stamp_camera","use_stamp_filename","use_stamp_memory"):
        if hasattr(sc.render, f): setattr(sc.render, f, False)
    sc.render.use_stamp_note = True; sc.render.stamp_note_text = TITLE.format(era=ERA)
    sc.render.stamp_font_size = 28 if not a.test else 14
    return sc

def add_camera(sc, name, loc, tgt, lens, ortho):
    cam = bpy.data.objects.new("Cam_" + name, bpy.data.cameras.new("Cam_" + name))
    sc.collection.objects.link(cam)
    cam.location = Vector(loc)
    d = Vector(tgt) - Vector(loc)
    cam.rotation_euler = d.to_track_quat("-Z", "Y").to_euler()
    cam.data.lens = lens; cam.data.clip_end = 20000
    if ortho:
        cam.data.type = "ORTHO"; cam.data.ortho_scale = ortho
    return cam

def main():
    t0 = time.time(); a = args()
    log("start " + time.strftime("%Y-%m-%d %H:%M:%S"))
    global ERA, INTERIOR, GRIME_ON, OUT_DIR; ERA = a.era; INTERIOR = a.interior
    GRIME_ON = not (a.clean or a.glb)     # glTF can't carry procedural grime
    if a.outdir: OUT_DIR = a.outdir
    log(f"grime: {'on, ' + ('1975 faded' if ERA >= 1960 else '1947 working soot') if GRIME_ON else 'off'}")
    osc = find_openscad(); pick_backend(osc); log(f"backend: {BACKEND or 'default'}")
    export_parts(osc)
    sc = build_scene(a)
    if a.glb:
        skip = {"Shops_" + p for p in a.glb_skip.split(",") if p}
        bpy.ops.object.select_all(action="DESELECT")
        for ob in sc.objects:
            ob.select_set(ob.name.startswith("Shops_") and ob.name not in skip)
        kw = dict(filepath=a.glb, export_format="GLB", use_selection=True, export_apply=True, export_yup=True)
        if a.draco:   # Draco mesh compression - the RSW viewer has the decoder (lib/draco)
            kw.update(export_draco_mesh_compression_enable=True, export_draco_mesh_compression_level=6,
                      export_draco_position_quantization=14, export_draco_normal_quantization=8)
        try:
            try: bpy.ops.export_scene.gltf(**kw)
            except Exception as e:
                if not a.draco: raise
                log(f"Draco export failed ({e}) - writing it uncompressed")
                for k in list(kw):
                    if k.startswith("export_draco"): kw.pop(k)
                bpy.ops.export_scene.gltf(**kw)
            log(f"glb saved {a.glb} ({os.path.getsize(a.glb)/1e6:.1f} MB)")
        except Exception as e:
            log(f"GLB export FAILED: {e}")
    os.makedirs(OUT_DIR, exist_ok=True)
    if a.views == "none": log("no views asked"); return
    names = [v for v in a.views.split(",") if v] or list(VIEWS)
    if a.test: names = names[:2]
    done = []
    for n in names:
        if n not in VIEWS: log("unknown view " + n); continue
        cam = add_camera(sc, n, *VIEWS[n]); sc.camera = cam
        out = os.path.join(OUT_DIR, f"Milwaukee_Shops_{ERA}_{n}{a.tag}{'_TEST' if a.test else ''}.png")
        sc.render.filepath = out
        t = time.time(); log(f"rendering {n} ...")
        bpy.ops.render.render(write_still=True)
        log(f"  saved {out} ({time.time()-t:.0f} s)"); done.append(out)
    with open(os.path.join(HERE, "DONE - Milwaukee Shops renders.txt"), "w") as f:
        f.write(f"started  {time.ctime(t0)}\nfinished {time.ctime()}\n")
        f.write("\n".join(done) + "\n")
    log(f"all done in {(time.time()-t0)/60:.1f} min")

main()
