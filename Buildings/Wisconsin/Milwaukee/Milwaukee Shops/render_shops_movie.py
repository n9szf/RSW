"""
Rib Side Works - Milwaukee Road Shops fly-through movie (rev 10, 15 Dec 2026).

Run from Blender in background mode, next to render_shops.py and grime.py:
    blender -b -P render_shops_movie.py -- [--era 1947] [--res 1920x1080] [--step 1]
                                           [--frames 0-3959] [--outdir DIR] [--assemble] [--test]

Running order (30 fps, 3960 frames = 2 min 12 s):
    0-150      title over the opening aerial, fade in from black
    150-1350   high orbit from the 35th St viaduct round the whole site
    1350-1650  descend to the locomotive transfer pit and run along it
    1650-2400  fly through LD-36: in at an empty stall door, past the stalls and the
               machine bays, out the east-end door past the office block
    2400-2950  over roundhouse 1 and its turntable, then west to CD-50
    2950-3400  through CD-50 along a shop track, out the south door
    3400-3960  climb back to the exact start position and view, fade to black

What it does
  1. Loads render_shops.py (STL export, materials with grime, sky, sun) and builds the
     site with INTERIOR on (hollow buildings with their contents), in EEVEE.
  2. Adds interior light (grey skylight under the monitors, hanging lamps) and light haze
     inside LD-36 and CD-50.
  3. Moves the camera along time-keyed waypoints (smooth, the last frame equals the first)
     and saves every frame as a PNG as soon as it is done: a stopped job resumes where it
     stopped (frames already on disk are skipped).
  4. --assemble: joins the frames into an MP4 in the sequencer, with the title cards and
     the fades, at Renders/Movie/Milwaukee_Shops_<era>_flythrough.mp4.
  --test : 854x480, every 30th frame, JPEG frames (a camera-path check, no MP4).
"""
import bpy, sys, os, glob, math, time, argparse
from mathutils import Vector

HERE = os.path.dirname(os.path.abspath(__file__))
FT = 0.3048
FPS = 30
N_FRAMES = 3960

# ---- load render_shops.py without running its main() ----
_rs_path = os.path.join(HERE, "render_shops.py")
_src = open(_rs_path, encoding="utf-8").read()
_cut = _src.rstrip().rfind("\nmain()")
RS = {"__file__": _rs_path, "__name__": "render_shops"}
exec(compile(_src[:_cut], _rs_path, "exec"), RS)

def log(m): print("[shops_movie] " + m, flush=True)

# ---- camera path: (frame, camera xyz ft, look-at xyz ft, lens mm) ----
def _orbit(a_deg, z=560, c=(-950, -520), r=1300):
    a = math.radians(a_deg); return (c[0] + r*math.cos(a), c[1] + r*math.sin(a), z)
A0 = math.degrees(math.atan2(-150 + 520, 300 + 950))          # 16.5 deg: the start point
START = ((300, -150, 520), (-950, -520, 0), 35)
KEYS = [
    (0,    *START),
    (150,  _orbit(A0),        (-950, -520, 0), 35),
] + [
    (150 + 150*k, _orbit(A0 - 45*k, 560 + 40*math.sin(math.radians(45*k))), (-950, -520, 0), 35) for k in range(1, 9)   # clockwise: south first
] + [
    # descend to the locomotive transfer pit (pit centre -710, -520; runs x -991 to -428)
    (1500, (-200, -500, 160),  (-700, -540, 0),   32),
    (1620, (-430, -521, 24),   (-700, -548, 6),   28),
    (1690, (-580, -522, 14),   (-666, -560, 9),   26),
    # LD-36: in at the empty stall door x -666 (doors 14 ft wide, arch top 24 ft)
    (1750, (-664, -534, 10),   (-666, -620, 9),   24),
    (1790, (-666, -556, 10),   (-664, -640, 9),   24),
    (1850, (-664, -606, 10),   (-600, -640, 9),   24),
    (1910, (-628, -628, 10),   (-480, -630, 10),  24),   # turn east down the machine bays
    (2050, (-540, -628, 11),   (-400, -632, 10),  24),
    (2170, (-455, -630, 10),   (-380, -652, 9),   24),
    (2240, (-424, -648, 10),   (-330, -652, 10),  24),   # out the east door (x -410, y -650) past the office block
    (2290, (-388, -651, 11),   (-250, -640, 18),  26),
    (2360, (-320, -620, 45),   (-693, -197, 0),   30),
    # roundhouse 1 and its turntable (-693, -197)
    (2470, (-560, -330, 95),   (-693, -197, 0),   30),
    (2560, (-770, -290, 70),   (-693, -197, 0),   30),
    (2640, (-880, -170, 80),   (-1400, -200, 20), 30),
    # west to CD-50, in at the north door on the shop track x -2181 (door 16 x 20 ft)
    (2800, (-1700, -120, 70),  (-2181, -260, 10), 30),
    (2920, (-2181, -140, 14),  (-2181, -260, 12), 26),
    (2975, (-2181, -205, 12),  (-2183, -320, 14), 24),
    (3040, (-2188, -290, 22),  (-2190, -480, 18), 24),
    (3300, (-2190, -1100, 22), (-2186, -1300, 14), 24),
    (3345, (-2186, -1165, 19), (-2181, -1320, 12), 24),
    (3390, (-2181, -1240, 12), (-2170, -1400, 20), 24),   # out the south door
    # climb back to the start
    (3480, (-2080, -1480, 150), (-1500, -900, 0), 30),
    (3700, (-800, -1300, 450), (-950, -520, 0),   35),
    (3900, *START),
    (3959, *START),
]

def _hermite(keys, f, idx):
    """time-keyed cubic Hermite (Catmull-Rom tangents by time), held at both ends"""
    if f <= keys[0][0]: return Vector(keys[0][idx]) if idx < 3 else keys[0][idx]
    if f >= keys[-1][0]: return Vector(keys[-1][idx]) if idx < 3 else keys[-1][idx]
    i = max(j for j in range(len(keys) - 1) if keys[j][0] <= f)
    t0, t1 = keys[i][0], keys[i+1][0]
    def val(j): v = keys[j][idx]; return Vector(v) if idx < 3 else Vector((v, 0, 0))
    def tan(j):
        if j == 0 or j == len(keys) - 1: return Vector((0, 0, 0))
        return (val(j+1) - val(j-1)) / (keys[j+1][0] - keys[j-1][0])
    h = t1 - t0; s = (f - t0) / h
    h00 = 2*s**3 - 3*s**2 + 1; h10 = s**3 - 2*s**2 + s; h01 = -2*s**3 + 3*s**2; h11 = s**3 - s**2
    p = val(i)*h00 + tan(i)*h*h10 + val(i+1)*h01 + tan(i+1)*h*h11
    return p if idx < 3 else p.x

def camera_at(f):
    return _hermite(KEYS, f, 1), _hermite(KEYS, f, 2), _hermite(KEYS, f, 3)

# ---- interior light and haze (feet in, metres out) ----
def _light(name, kind, xyz, energy, color, size=None, rot=(0, 0, 0)):
    ld = bpy.data.lights.new(name, kind); ld.energy = energy; ld.color = color
    if kind == "AREA" and size:
        ld.shape = "RECTANGLE"; ld.size, ld.size_y = size[0]*FT, size[1]*FT
    if kind == "POINT": ld.shadow_soft_size = 0.15
    ob = bpy.data.objects.new(name, ld); ob.location = Vector(xyz) * FT; ob.rotation_euler = rot
    bpy.context.scene.collection.objects.link(ob); return ob

def _haze_box(name, x0, x1, y0, y1, z1, density):
    bpy.ops.mesh.primitive_cube_add(location=(((x0+x1)/2)*FT, ((y0+y1)/2)*FT, (z1/2)*FT))
    ob = bpy.context.active_object; ob.name = name
    ob.scale = ((x1-x0)/2*FT, (y1-y0)/2*FT, z1/2*FT)
    m = bpy.data.materials.new(name); m.use_nodes = True; nt = m.node_tree
    for n in list(nt.nodes):
        if n.type != "OUTPUT_MATERIAL": nt.nodes.remove(n)
    v = nt.nodes.new("ShaderNodeVolumePrincipled"); v.inputs["Density"].default_value = density
    v.inputs["Color"].default_value = (0.55, 0.52, 0.48, 1)
    nt.links.new(v.outputs[0], nt.nodes["Material Output"].inputs["Volume"])
    ob.data.materials.append(m); ob.visible_shadow = False
    return ob

def add_interior_light(gain, haze):
    sky = (0.82, 0.86, 0.92); lamp = (1.0, 0.78, 0.52)
    # LD-36: grey daylight under the ridge monitor, lamps over the stalls and machine bays
    _light("LD36_monitor", "AREA", (-622, -604, 46), 9000*gain, sky, (410, 20))
    _light("LD36_aisle", "AREA", (-622, -688, 26), 3000*gain, sky, (410, 40))
    for x in range(-812, -409, 44):
        for y, z in ((-578, 25), (-624, 25), (-690, 14)):
            _light(f"LD36_lamp_{x}_{y}", "POINT", (x, y, z), 250*gain, lamp)
    # CD-50: daylight from the bay roofs, lamp rows
    _light("CD50_roof", "AREA", (-2181, -709, 37), 30000*gain, sky, (200, 1010))
    for y in range(-1180, -219, 120):
        for x in (-2257, -2166, -2105):
            _light(f"CD50_lamp_{x}_{y}", "POINT", (x, y, 20), 250*gain, lamp)
    if haze > 0:
        _haze_box("LD36_haze", -832, -412, -714, -550, 50, haze)
        _haze_box("CD50_haze", -2285, -2077, -1218, -200, 40, haze)
        ee = bpy.context.scene.eevee
        for k, v in (("volumetric_tile_size", "8"), ("volumetric_samples", 32), ("volumetric_end", 400.0)):
            try: setattr(ee, k, v)
            except Exception: pass

def args():
    argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    p = argparse.ArgumentParser()
    p.add_argument("--era", type=int, default=1947)
    p.add_argument("--res", default="1920x1080")
    p.add_argument("--samples", type=int, default=32, help="EEVEE samples a frame")
    p.add_argument("--step", type=int, default=1, help="render every Nth frame")
    p.add_argument("--frames", default="", help="first-last, e.g. 0-3959")
    p.add_argument("--outdir", default="", help="frame folder (default Renders/Movie/frames_<era>)")
    p.add_argument("--gain", type=float, default=1.0, help="interior light multiplier")
    p.add_argument("--haze", type=float, default=0.012, help="interior haze density per metre (0 = off)")
    p.add_argument("--test", action="store_true", help="854x480, every 30th frame, JPEG")
    p.add_argument("--assemble", action="store_true", help="join the frames into the MP4 with titles and fades")
    p.add_argument("--mp4", default="", help="MP4 path (default Renders/Movie/Milwaukee_Shops_<era>_flythrough.mp4)")
    return p.parse_args(argv)

def render_frames(a):
    RS["ERA"] = a.era; RS["INTERIOR"] = True; RS["GRIME_ON"] = True
    osc = RS["find_openscad"](); RS["pick_backend"](osc); RS["export_parts"](osc)
    ns = argparse.Namespace(test=False, res=a.res, samples=a.samples, gpu=True, engine="eevee",
                            glb="", clean=False, views="", interior=True)
    sc = RS["build_scene"](ns)
    w, h = (854, 480) if a.test else map(int, a.res.lower().split("x"))
    sc.render.resolution_x, sc.render.resolution_y = w, h
    sc.render.resolution_percentage = 100
    sc.render.use_stamp = False
    sc.render.fps = FPS
    try: sc.eevee.taa_render_samples = 16 if a.test else a.samples
    except Exception: pass
    add_interior_light(a.gain, a.haze)
    cam = bpy.data.objects.new("MovieCam", bpy.data.cameras.new("MovieCam"))
    sc.collection.objects.link(cam); sc.camera = cam
    cam.data.clip_start = 0.1; cam.data.clip_end = 20000; cam.data.sensor_width = 36
    im = sc.render.image_settings
    if a.test: im.file_format = "JPEG"; im.quality = 85; ext = ".jpg"
    else: im.file_format = "PNG"; im.color_mode = "RGB"; im.compression = 15; ext = ".png"
    fdir = a.outdir or os.path.join(HERE, "Renders", "Movie", f"frames_{a.era}{'_test' if a.test else ''}")
    os.makedirs(fdir, exist_ok=True)
    f0, f1 = (0, N_FRAMES - 1)
    if a.frames: f0, f1 = map(int, a.frames.split("-"))
    step = 30 if a.test else a.step
    todo = [f for f in range(f0, f1 + 1, step) if not os.path.exists(os.path.join(fdir, f"frame_{f:04d}{ext}"))]
    log(f"{len(todo)} frames to render ({f0}-{f1} step {step}), {w}x{h}, into {fdir}")
    t0 = time.time()
    for n, f in enumerate(todo):
        loc, look, lens = camera_at(f)
        cam.location = loc * FT
        cam.rotation_euler = ((look - loc) * FT).to_track_quat("-Z", "Y").to_euler()
        cam.data.lens = lens
        sc.frame_current = f
        tmp = os.path.join(fdir, f"tmp_{f:04d}")
        sc.render.filepath = tmp
        bpy.ops.render.render(write_still=True)
        os.replace(tmp + ext, os.path.join(fdir, f"frame_{f:04d}{ext}"))
        if n % 30 == 0 or n == len(todo) - 1:
            el = time.time() - t0; per = el / (n + 1)
            log(f"[{n+1}/{len(todo)}] frame {f}  {per:.1f} s/frame, about {per*(len(todo)-n-1)/60:.0f} min left")
    log(f"frames done in {(time.time()-t0)/60:.1f} min")
    return fdir

def assemble(a, fdir):
    """sequencer: frames + title cards + fades -> H.264 MP4"""
    files = sorted(glob.glob(os.path.join(fdir, "frame_*.png")))
    if not files: log("no frames to assemble"); return
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    w, h = map(int, a.res.lower().split("x"))
    sc.render.resolution_x, sc.render.resolution_y = w, h; sc.render.resolution_percentage = 100
    sc.render.fps = FPS; sc.frame_start = 1; sc.frame_end = len(files)
    se = sc.sequence_editor_create()
    img = se.strips.new_image("frames", files[0], 1, 1)
    for p in files[1:]: img.elements.append(os.path.basename(p))
    n = len(files)
    def text(name, body, size, y, f0, f1, ch):
        t = se.strips.new_effect(name, "TEXT", ch, f0, length=f1 - f0)
        t.text = body; t.font_size = size; t.color = (0.96, 0.93, 0.86, 1)
        t.location = (0.5, y); t.use_shadow = True
        for k in ("alignment_x", "align_x"):
            if hasattr(t, k): setattr(t, k, "CENTER")
        t.blend_alpha = 0.0; t.keyframe_insert("blend_alpha", frame=f0)
        t.blend_alpha = 1.0; t.keyframe_insert("blend_alpha", frame=f0 + 20)
        t.keyframe_insert("blend_alpha", frame=f1 - 25)
        t.blend_alpha = 0.0; t.keyframe_insert("blend_alpha", frame=f1)
    s = h / 1080
    text("title", "Milwaukee Road Shops - Menomonee Valley, Milwaukee", int(54*s), 0.60, 15, 150, 3)
    text("year", str(a.era), int(110*s), 0.47, 35, 150, 4)
    text("rsw", "Rib Side Works", int(44*s), 0.36, 55, 150, 5)
    black = se.strips.new_effect("fade", "COLOR", 6, 1, length=n)
    black.color = (0, 0, 0)
    for fr, v in ((1, 1.0), (46, 0.0), (n - 120, 0.0), (n, 1.0)):
        black.blend_alpha = v; black.keyframe_insert("blend_alpha", frame=fr)
    im = sc.render.image_settings
    im.media_type = "VIDEO"; im.file_format = "FFMPEG"
    ff = sc.render.ffmpeg; ff.format = "MPEG4"; ff.codec = "H264"
    try: ff.constant_rate_factor = "HIGH"
    except Exception: pass
    try: ff.ffmpeg_preset = "GOOD"
    except Exception: pass
    out = a.mp4 or os.path.join(HERE, "Renders", "Movie", f"Milwaukee_Shops_{a.era}_flythrough.mp4")
    os.makedirs(os.path.dirname(out), exist_ok=True)
    sc.render.filepath = out; sc.render.use_file_extension = False
    t0 = time.time(); bpy.ops.render.render(animation=True)
    log(f"MP4 saved {out} ({os.path.getsize(out)/1e6:.0f} MB, {(time.time()-t0)/60:.1f} min)")

def main():
    a = args(); log("start " + time.strftime("%Y-%m-%d %H:%M:%S"))
    fdir = a.outdir or os.path.join(HERE, "Renders", "Movie", f"frames_{a.era}{'_test' if a.test else ''}")
    if not a.assemble or not glob.glob(os.path.join(fdir, "frame_*.png")):
        fdir = render_frames(a)
    if a.assemble and not a.test: assemble(a, fdir)

main()
