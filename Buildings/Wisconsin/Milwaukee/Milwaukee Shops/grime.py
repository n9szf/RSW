"""
Rib Side Works - shop grime for render_shops.py (rev 10, 15 Dec 2026).

Procedural dirt for a working steam shop, built only from world position,
normals and ambient occlusion, so it needs no UVs and holds in EEVEE.

  kind     what gets it
  wall     brick, cream (Cream City brick), stacks (concrete, viaduct: same, no coursing):
           coal-smoke soot darkest high up and under eaves, streaks running
           down, lighter splash band at the base, brick coursing, re-pointing
  siding   steel: soot, plus rust (more in 1975)
  roof     tar paper / slate: black with soot, grey film; 1975 rust patches
  glass    factory sash filmed grey; 1975 broken, boarded and painted panes
  ground   cinders; oil stains; 1975 weeds
  ballast  black cinder ballast; 1975 weeds
  rail     soot-black steel with rust (rails, switch stands, tables)
  plain    light grime only (rolling stock, ties, water, valley)

ERA < 1960 = working soot (1947).  ERA >= 1960 = the late look (1975):
soot faded and rain-washed, rust, weeds, broken glass.
"""
import bpy

SOOT = (0.030, 0.027, 0.024)
RUST = (0.24, 0.11, 0.05)
WEED = (0.10, 0.12, 0.05)
PLY  = (0.36, 0.28, 0.18)   # plywood over a broken sash
PAINT_PANE = (0.27, 0.30, 0.26)


class G:
    """Tiny helper for building node trees in a few lines."""
    def __init__(self, mat):
        self.nt = mat.node_tree; self.n = self.nt.nodes; self.l = self.nt.links
        self.x = -1400

    def node(self, kind, **kw):
        nd = self.n.new(kind); nd.location = (self.x, 0); self.x += 40
        for k, v in kw.items():
            if k.startswith("i_"):
                key = k[2:]
                key = int(key) if key.isdigit() else key.replace("_", " ").title() if key not in nd.inputs else key
                nd.inputs[key].default_value = v
            else:
                setattr(nd, k, v)
        return nd

    def link(self, a, b):
        self.l.new(a, b); return b

    def math(self, op, a, b=None, clamp=False):
        m = self.node("ShaderNodeMath", operation=op, use_clamp=clamp)
        for i, v in enumerate((a, b)):
            if v is None: continue
            if isinstance(v, (int, float)): m.inputs[i].default_value = v
            else: self.link(v, m.inputs[i])
        return m.outputs[0]

    def mix_rgb(self, fac, a, b, blend="MIX"):
        m = self.node("ShaderNodeMix", data_type="RGBA", blend_type=blend, clamp_result=True)
        for sock, v in ((m.inputs[0], fac), (m.inputs[6], a), (m.inputs[7], b)):
            if isinstance(v, (int, float)): sock.default_value = v
            elif isinstance(v, tuple): sock.default_value = (*v, 1) if len(v) == 3 else v
            else: self.link(v, sock)
        return m.outputs[2]

    def mix_f(self, fac, a, b):
        m = self.node("ShaderNodeMix", data_type="FLOAT", clamp_factor=True)
        for sock, v in ((m.inputs[0], fac), (m.inputs[2], a), (m.inputs[3], b)):
            if isinstance(v, (int, float)): sock.default_value = v
            else: self.link(v, sock)
        return m.outputs[0]

    def ramp(self, src, lo, hi):
        """Smooth 0..1 between lo and hi."""
        m = self.node("ShaderNodeMapRange", interpolation_type="SMOOTHSTEP")
        self.link(src, m.inputs["Value"])
        m.inputs["From Min"].default_value = lo; m.inputs["From Max"].default_value = hi
        return m.outputs["Result"]

    def noise(self, vec, scale, detail=4.0, rough=0.55):
        t = self.node("ShaderNodeTexNoise", noise_dimensions="3D")
        self.link(vec, t.inputs["Vector"])
        t.inputs["Scale"].default_value = scale; t.inputs["Detail"].default_value = detail
        t.inputs["Roughness"].default_value = rough
        return t.outputs["Fac"]

    def scaled(self, vec, sx, sy, sz):
        m = self.node("ShaderNodeVectorMath", operation="MULTIPLY")
        self.link(vec, m.inputs[0]); m.inputs[1].default_value = (sx, sy, sz)
        return m.outputs[0]


def _walls_uv(g, pos, nrm):
    """Box-projected wall coordinate: (along the wall, up)."""
    sx = g.node("ShaderNodeSeparateXYZ"); g.link(pos, sx.inputs[0])
    sn = g.node("ShaderNodeSeparateXYZ"); g.link(nrm, sn.inputs[0])
    ax = g.math("ABSOLUTE", sn.outputs["X"]); ay = g.math("ABSOLUTE", sn.outputs["Y"])
    u = g.math("ADD", g.math("MULTIPLY", sx.outputs["X"], ay), g.math("MULTIPLY", sx.outputs["Y"], ax))
    cv = g.node("ShaderNodeCombineXYZ"); g.link(u, cv.inputs["X"]); g.link(sx.outputs["Z"], cv.inputs["Y"])
    return cv.outputs[0], sx.outputs["Z"], sn.outputs["Z"]


def grime_material(name, rgb, rough, metal, kind, era):
    late = era >= 1960
    m = bpy.data.materials.new("RSW_" + name)
    m.use_nodes = True
    g = G(m)
    bsdf = g.n.get("Principled BSDF")
    geo = g.node("ShaderNodeNewGeometry")
    pos, nrm = geo.outputs["Position"], geo.outputs["Normal"]
    ao = g.node("ShaderNodeAmbientOcclusion", samples=8, only_local=False)
    ao.inputs["Distance"].default_value = 2.5
    crevice = g.math("SUBTRACT", 1.0, ao.outputs["AO"], clamp=True)          # 1 in corners, under eaves
    grime = g.ramp(g.noise(pos, 0.35, 6.0, 0.6), 0.35, 0.75)                 # low, all-over grime
    blot = g.ramp(g.noise(pos, 0.05, 3.0, 0.5), 0.45, 0.70)                  # big patches (re-pointing, washed areas)
    streak = g.ramp(g.noise(g.scaled(pos, 2.2, 2.2, 0.06), 1.0, 3.0, 0.5), 0.45, 0.80)   # long vertical runs
    sz = g.node("ShaderNodeSeparateXYZ"); g.link(pos, sz.inputs[0]); z = sz.outputs["Z"]
    base_col = (*rgb, 1)
    col = base_col; rgh = rough; met = metal

    brick = kind == "wall"
    if kind == "concrete": kind = "wall"
    if kind in ("wall", "siding"):
        uv, zz, nz = _walls_uv(g, pos, nrm)
        high = g.ramp(z, 1.5, 14.0)                                           # darker the higher up
        splash = g.math("SUBTRACT", 1.0, g.ramp(z, 0.15, 0.9))                # rain splash at the foot
        tops = g.ramp(nz, 0.5, 0.9)                                           # sills, ledges, copings catch soot
        s = g.math("MULTIPLY", 0.30 if late else 0.40, high)
        s = g.math("ADD", s, g.math("MULTIPLY", 0.45 if late else 0.35, streak))
        s = g.math("ADD", s, g.math("MULTIPLY", 0.55, crevice))
        s = g.math("ADD", s, g.math("MULTIPLY", 0.15, grime))
        s = g.math("ADD", s, g.math("MULTIPLY", 0.25, tops))
        s = g.math("ADD", s, 0.50 if late else 0.64)
        s = g.math("SUBTRACT", s, g.math("MULTIPLY", g.math("MULTIPLY", 0.30, splash), g.math("SUBTRACT", 1.0, tops)))   # splash on walls only
        if not brick: s = g.math("ADD", s, g.math("MULTIPLY", tops, 0.35))                     # flat concrete: trodden dirt
        s = g.math("SUBTRACT", s, g.math("MULTIPLY", 0.18, blot), clamp=True)
        if brick:
            br = g.node("ShaderNodeTexBrick", offset=0.5, squash=1.0)
            g.link(uv, br.inputs["Vector"])
            br.inputs["Scale"].default_value = 1.0
            br.inputs["Brick Width"].default_value = 0.215; br.inputs["Row Height"].default_value = 0.068
            br.inputs["Mortar Size"].default_value = 0.010
            br.inputs["Color1"].default_value = base_col
            br.inputs["Color2"].default_value = tuple(c * 0.85 for c in rgb) + (1,)
            br.inputs["Mortar"].default_value = tuple(min(1, c * 1.25 + 0.05) for c in rgb) + (1,)
            col = br.outputs["Color"]
            col = g.mix_rgb(g.math("MULTIPLY", blot, 0.25), col, tuple(min(1, c * 1.15) for c in rgb))  # re-pointed patches
        col = g.mix_rgb(s, col, SOOT)
        if kind == "siding":
            rust = g.ramp(g.noise(pos, 0.9, 5.0, 0.65), 0.62 if late else 0.74, 0.82)
            rust = g.math("MAXIMUM", rust, g.math("MULTIPLY", streak, 0.6 if late else 0.2))
            col = g.mix_rgb(g.math("MULTIPLY", rust, 0.8), col, RUST)
            rgh = g.mix_f(rust, rough, 0.9)
        else:
            rgh = g.mix_f(s, rough, 0.95)

    elif kind == "roof":
        film = g.ramp(g.noise(pos, 0.12, 4.0, 0.6), 0.4, 0.8)
        col = g.mix_rgb(g.math("MULTIPLY", film, 0.20), (0.035, 0.034, 0.033, 1), (0.10, 0.10, 0.095))   # soot-black, thin grey dust film
        col = g.mix_rgb(g.math("MULTIPLY", crevice, 0.8), col, SOOT)                   # crusted round smoke jacks
        if late:
            rust = g.ramp(g.noise(pos, 0.6, 5.0, 0.6), 0.66, 0.80)
            col = g.mix_rgb(g.math("MULTIPLY", rust, 0.6), col, RUST)
        rgh = g.mix_f(film, rough, 0.95)

    elif kind == "glass":
        film = g.ramp(g.noise(pos, 0.6, 4.0, 0.6), 0.3, 0.8)
        col = g.mix_rgb(g.math("ADD", g.math("MULTIPLY", film, 0.4), 0.45), (0.10, 0.11, 0.11, 1), (0.16, 0.16, 0.15))
        col = g.mix_rgb(g.math("MULTIPLY", streak, 0.5), col, SOOT)
        rgh = g.mix_f(film, 0.55, 0.85)
        if late:   # pane groups: broken (dark hole), boarded (plywood) or painted over
            uv, zz, nz = _walls_uv(g, pos, nrm)
            v = g.node("ShaderNodeTexVoronoi", voronoi_dimensions="2D", feature="F1")
            g.link(uv, v.inputs["Vector"]); v.inputs["Scale"].default_value = 0.55
            v.inputs["Randomness"].default_value = 0.0
            sep = g.node("ShaderNodeSeparateColor"); g.link(v.outputs["Color"], sep.inputs[0])
            r = sep.outputs["Red"]
            broken = g.math("LESS_THAN", r, 0.10)
            boarded = g.math("MULTIPLY", g.math("GREATER_THAN", r, 0.10), g.math("LESS_THAN", r, 0.22))
            painted = g.math("MULTIPLY", g.math("GREATER_THAN", r, 0.22), g.math("LESS_THAN", r, 0.30))
            col = g.mix_rgb(broken, col, (0.005, 0.005, 0.005))
            col = g.mix_rgb(boarded, col, PLY)
            col = g.mix_rgb(painted, col, PAINT_PANE)
            rgh = g.mix_f(g.math("MAXIMUM", boarded, painted), rgh, 0.85)

    elif kind in ("ground", "ballast"):
        oil = g.ramp(g.noise(pos, 0.08, 3.0, 0.5), 0.62, 0.70)
        col = g.mix_rgb(g.math("ADD", g.math("MULTIPLY", grime, 0.3), 0.65), base_col, (0.035, 0.033, 0.031))
        col = g.mix_rgb(g.math("MULTIPLY", oil, 0.85), col, (0.015, 0.014, 0.013))     # oil stains
        rgh = g.mix_f(oil, rough, 0.35)                                               # oil shines a little
        if late:
            weeds = g.ramp(g.noise(pos, 0.25, 6.0, 0.7), 0.58, 0.72)
            col = g.mix_rgb(weeds, col, WEED)
            rgh = g.mix_f(weeds, rgh, 0.95)

    elif kind == "rail":
        rust = g.ramp(g.noise(pos, 1.4, 5.0, 0.6), 0.45 if late else 0.60, 0.80)
        col = g.mix_rgb(0.65, base_col, SOOT)
        col = g.mix_rgb(g.math("MULTIPLY", rust, 0.85 if late else 0.55), col, RUST)
        rgh = g.mix_f(rust, rough, 0.9); met = g.mix_f(rust, metal, 0.1)

    else:   # plain
        col = g.mix_rgb(g.math("MULTIPLY", g.math("ADD", grime, crevice), 0.35), base_col, SOOT)

    for key, v in (("Base Color", col), ("Roughness", rgh), ("Metallic", met)):
        if isinstance(v, (int, float)): bsdf.inputs[key].default_value = v
        elif isinstance(v, tuple): bsdf.inputs[key].default_value = v
        else: g.link(v, bsdf.inputs[key])
    return m


# which grime each site part gets
KIND = {"ground": "ground", "brick": "wall", "cream": "wall", "steel": "siding",
        "concrete": "concrete", "cars": "plain", "roof": "roof", "glass": "glass",
        "track": "rail", "ties": "plain", "ballast": "ballast", "stacks": "wall",
        "water": "plain", "viaduct": "concrete", "valley": "plain",
        "wood": "plain", "green": "plain", "loco": "plain"}
