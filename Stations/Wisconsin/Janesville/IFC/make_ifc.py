"""make_ifc.py - Janesville 1909 depot as an IFC4 file (Revit, Navisworks, any BIM tool), real size in metres.

Walls and partitions are real IFC walls built from the wall tables (walls.scad / interior_walls.scad, echoed by
OpenSCAD) with their window and door openings cut; each window / door from the model sits in its opening.
Everything else (roofs, canopy, floors, wainscot, stone trim, fittings, furniture, lamps, signs, platform, track)
comes from the GLB pieces as meshes, sorted into IFC classes, coloured as in the renders.  Rooms are IfcSpaces.
    python make_ifc.py <pieces dir> <ext.echo> <int.echo> <out.ifc> [--light]
"""
import sys, os, re, json, math, time
import numpy as np, trimesh, ifcopenshell, ifcopenshell.guid
from stl import mesh as stlmesh

PIECES, EXT, INT, OUT = sys.argv[1:5]; LIGHT = "--light" in sys.argv
K = 29 / 1000.0                          # model mm -> real metres
t0 = time.time()
def say(m): print(f"[{time.time() - t0:6.1f}s] {m}", flush=True)

def echo_rows(path, key):
    rows = []
    for line in open(path):
        m = re.match(r'ECHO: ' + key + r' = (.*)$', line.strip())
        if m: rows.append(json.loads(m.group(1).replace("undef", "null")))
    return rows
WROWS = echo_rows(EXT, "WROW"); IROWS = echo_rows(INT, "IROW"); C = echo_rows(EXT, "COMMON")[0]
SCALE, FLOOR_Z, MAIN_DEPTH, X_MAIN_E, LUNCH_Y0, LUNCH_Y1, X_BAG_W, X_BAG_E, BAG_Y0, BAG_Y1, FT = C
X_SPLIT = (X_MAIN_E + X_BAG_W) / 2        # model mm: east of this = baggage building
PJ = json.load(open(os.path.join(PIECES, "pieces.json")))
COL = {p["name"]: p for p in PJ["pieces"]}

f = ifcopenshell.file(schema="IFC4")
G = lambda: ifcopenshell.guid.new()
owner = f.createIfcOwnerHistory(
    f.createIfcPersonAndOrganization(f.createIfcPerson(FamilyName="Rib Side Works"), f.createIfcOrganization(Name="Rib Side Works")),
    f.createIfcApplication(f.createIfcOrganization(Name="Rib Side Works"), "1.0", "RSW make_ifc.py", "RSW"),
    ChangeAction="ADDED", CreationDate=int(time.time()))
P3 = lambda x, y, z: f.createIfcCartesianPoint((float(x), float(y), float(z)))
D3 = lambda x, y, z: f.createIfcDirection((float(x), float(y), float(z)))
ORIGIN = P3(0, 0, 0)
def ax(loc=(0, 0, 0), z=(0, 0, 1), x=(1, 0, 0)): return f.createIfcAxis2Placement3D(P3(*loc), D3(*z), D3(*x))
WORLD = ax()
ctx = f.createIfcGeometricRepresentationContext(None, "Model", 3, 1e-5, WORLD, f.createIfcDirection((0., 1.)))
body = f.createIfcGeometricRepresentationSubContext("Body", "Model", None, None, None, None, ctx, None, "MODEL_VIEW", None)
units = f.createIfcUnitAssignment([f.createIfcSIUnit(None, "LENGTHUNIT", None, "METRE"),
                                   f.createIfcSIUnit(None, "AREAUNIT", None, "SQUARE_METRE"),
                                   f.createIfcSIUnit(None, "VOLUMEUNIT", None, "CUBIC_METRE"),
                                   f.createIfcSIUnit(None, "PLANEANGLEUNIT", None, "RADIAN")])
project = f.createIfcProject(G(), owner, "Janesville WI depot (C.M.&St.P. Ry.) - 1909", "Rib Side Works model, full size", None, None, None, [ctx], units)
def place(rel=None, loc=(0, 0, 0), z=(0, 0, 1), x=(1, 0, 0)): return f.createIfcLocalPlacement(rel, ax(loc, z, x))
site_pl = place()
site = f.createIfcSite(G(), owner, "Janesville depot grounds", "Frost & Granger, 1902; as of about 1909", None, site_pl, None, None, "ELEMENT",
                       (42, 40, 58), (-89, -1, -12), 245.0, None, None)
def building(name, desc):
    b = f.createIfcBuilding(G(), owner, name, desc, None, place(site_pl), None, None, "ELEMENT", None, None, None)
    st = f.createIfcBuildingStorey(G(), owner, "Main floor", "Finished floor 1'-9\" above grade", None, place(b.ObjectPlacement), None, None, "ELEMENT", FLOOR_Z * K)
    f.createIfcRelAggregates(G(), owner, None, None, b, [st]); return b, st
depot, depot_st = building("Passenger depot", "Waiting rooms, ticket office, smoking room, lunch room and kitchen")
bag, bag_st = building("Baggage and express building", "47'-2\" x 25'-4\", 42 ft east of the depot")
f.createIfcRelAggregates(G(), owner, None, None, project, [site]); f.createIfcRelAggregates(G(), owner, None, None, site, [depot, bag])
CONTAIN = {"depot": [], "bag": [], "site": []}
SPACES = {"depot": [], "bag": []}

STYLES = {}
def style(name):
    if name in STYLES: return STYLES[name]
    p = COL.get(name, {"colour": "#808080"}); h = p["colour"].lstrip("#")
    r, g, b = (int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))
    rgb = f.createIfcColourRgb(None, r, g, b)
    alpha = p.get("alpha"); tr = 0.0 if alpha is None else 1.0 - alpha
    rend = f.createIfcSurfaceStyleRendering(rgb, tr, None, None, None, None, None, None, "NOTDEFINED")
    s = f.createIfcSurfaceStyle(name, "BOTH", [rend]); STYLES[name] = s; return s
def styled(item, name): f.createIfcStyledItem(item, [style(name)], None); return item

def tri_item(V, F):
    V = np.round(np.asarray(V, dtype=float), 4)
    pl = f.createIfcCartesianPointList3D([tuple(map(float, v)) for v in V])
    return f.createIfcTriangulatedFaceSet(pl, None, None, [tuple(int(i) + 1 for i in t) for t in F], None)
def product(cls, name, items, where, desc=None, ptype=None, pl=None, rep_type="Tessellation"):
    rep = f.createIfcShapeRepresentation(body, "Body", rep_type, items)
    kw = {}
    if ptype: kw["PredefinedType"] = ptype
    e = f.create_entity(cls, GlobalId=G(), OwnerHistory=owner, Name=name, Description=desc,
                        ObjectPlacement=pl or place(), Representation=f.createIfcProductDefinitionShape(None, None, [rep]), **kw)
    CONTAIN[where].append(e); return e

# ------------------------------------------------------------------ meshes
def load(name):
    m = stlmesh.Mesh.from_file(os.path.join(PIECES, name + ".stl"))
    tm = trimesh.Trimesh(vertices=m.vectors.reshape(-1, 3), faces=np.arange(len(m.vectors) * 3).reshape(-1, 3), process=True)
    tm.merge_vertices(); tm.remove_unreferenced_vertices(); return tm
def decimate(tm, keep):
    if keep >= 1 or len(tm.faces) < 4000: return tm
    import fast_simplification
    v, fc = fast_simplification.simplify(np.asarray(tm.vertices, np.float32), np.asarray(tm.faces, np.int64), target_reduction=1 - keep)
    return trimesh.Trimesh(v, fc, process=False)
def by_building(tm):
    """split a piece's triangles at X_SPLIT: depot part and baggage-building part"""
    cx = tm.triangles_center[:, 0]; out = {}
    for key, sel in (("depot", cx < X_SPLIT), ("bag", cx >= X_SPLIT)):
        if sel.any():
            sub = tm.submesh([np.where(sel)[0]], append=True); out[key] = sub
    return out
def mesh_item(tm, name): return styled(tri_item(np.asarray(tm.vertices) * K, tm.faces), name)

# piece -> (IFC class, element name, predefined type, keep fraction for decimation)
MAP = {
 "foundation": ("IfcFooting", "Stone foundation and floor deck", "STRIP_FOOTING", 1),
 "stone": ("IfcMember", "Stone belt courses, sills and water table", "USERDEFINED", 1),
 "roofs": ("IfcRoof", "Roof (slate)", "HIP_ROOF", 0.18 if not LIGHT else 0.08),
 "canopy": ("IfcRoof", "Platform canopy", "USERDEFINED", 0.25 if not LIGHT else 0.1),
 "platform": ("IfcSlab", "Brick platform", "FLOOR", 1),
 "track": ("IfcBuildingElementProxy", "Main track (rails and ties)", None, 1),
 "sign_board": ("IfcBuildingElementProxy", "JANESVILLE name board (west end)", None, 1),
 "sign_letters": ("IfcBuildingElementProxy", "JANESVILLE name board letters", None, 1),
 "oval_board": ("IfcBuildingElementProxy", "JANESVILLE oval signs (canopy ends)", None, 1),
 "oval_letters": ("IfcBuildingElementProxy", "JANESVILLE oval sign letters", None, 1),
 "liner_cream": ("IfcCovering", "Plaster wall finish (cream)", "CLADDING", 1),
 "liner_pine": ("IfcCovering", "Varnished pine wainscot", "CLADDING", 1 if not LIGHT else 0.4),
 "fit_ceilings": ("IfcCovering", "Plaster ceilings", "CEILING", 1),
 "d_plaster": ("IfcCovering", "Plaster ceilings and beams (1909)", "CEILING", 1),
 "fit_floor_wood": ("IfcCovering", "Maple floor", "FLOORING", 1),
 "fit_floor_herring": ("IfcCovering", "Herringbone tile floor", "FLOORING", 1 if not LIGHT else 0.25),
 "fit_floor_grout": ("IfcCovering", "Floor tile grout", "FLOORING", 1 if not LIGHT else 0.2),
 "fit_floor_white": ("IfcCovering", "White tile floor (toilets)", "FLOORING", 1),
 "fit_floor_black": ("IfcCovering", "Black tile floor border", "FLOORING", 1),
 "d_porcelain": ("IfcSanitaryTerminal", "Toilets, urinals and lavatories (porcelain)", "NOTDEFINED", 1),
 "d_bulb": ("IfcLightFixture", "Pendant lamp bulbs", "NOTDEFINED", 1),
 "d_shade": ("IfcLightFixture", "Green-shade desk lamps", "NOTDEFINED", 1),
 "fit_board_black": ("IfcFurniture", "Train board (C.M.&St.P. Ry.)", None, 1),
 "fit_board_white": ("IfcFurniture", "Train board lettering", None, 1),
}
for i in range(4): MAP[f"fit_tclock_{i}"] = ("IfcFurniture", "Ticket-window regulator clocks", None, 1)
LABEL = {"oak": "Oak furniture and fittings", "oak_dark": "Dark oak fittings, doors and ceiling beams", "marble": "Marble counter tops and toilet stalls",
         "nickel": "Nickel fittings", "brass": "Brass fittings and lamp fixtures", "iron": "Cast iron (range, stove, stool bases)",
         "leather": "Leather seats", "mirror": "Mirrors", "glass": "Glass (lamp globes, pie case, urns)", "crockery": "Crockery",
         "copper": "Copper pots and urns", "steel": "Steel (kitchen)", "bread": "Pies and bread", "frame": "Picture frames",
         "gilt": "Gilt frame edges", "mat": "Picture mats", "paper": "Paper (timetables, tickets)", "black": "Black fittings (telephone, sounder, stove pipe)",
         "cream": "Clock faces", "crates": "Baggage crates and trunks"}
for p in PJ["pieces"]:
    n = p["name"]
    if n.startswith("d_") and n not in MAP: MAP[n] = ("IfcFurniture", LABEL.get(n[2:], n[2:].replace("_", " ")), None, 1)
    if n.startswith("fit_furn_") and n not in MAP: MAP[n] = ("IfcFurniture", "Waiting room benches and furniture (" + n[9:] + ")", None, 1)
MAP["fit_crates"] = ("IfcFurniture", LABEL["crates"], None, 1)

# ------------------------------------------------------------------ walls with openings
def opening_poly(o, off):
    """2D outline (u, v) in model mm of one opening on its panel"""
    typ, c, w, b, t = o; c = c * FT - off; w *= FT; b *= FT; t *= FT
    b0 = b - (1 if b == 0 else 0)
    pts = [(c - w / 2, b0), (c + w / 2, b0), (c + w / 2, t)]
    if typ == "arch":
        for i in range(1, 16): a = math.pi * i / 16; pts.append((c + w / 2 * math.cos(a), t + w / 2 * math.sin(a)))
        top = t + w / 2
    else: top = t
    pts.append((c - w / 2, t)); return typ, pts, (c - w / 2, c + w / 2, b0, top)

def profile(pts): return f.createIfcArbitraryClosedProfileDef("AREA", None, f.createIfcPolyline([f.createIfcCartesianPoint((float(u * K), float(v * K))) for u, v in pts + [pts[0]]]))
OPENINGS = []          # (opening entity, kind, world box, wall name, index)
def make_wall(name, origin, ang, off, L, T, H, openings, centred, where, desc):
    a = math.radians(ang); ux, uy = math.cos(a), math.sin(a)
    ox, oy = origin[0] + ux * off, origin[1] + uy * off
    if centred: ox, oy = ox + uy * T / 2, oy - ux * T / 2           # partitions: table line is the wall's centre
    wpl = place(None, (ox * K, oy * K, FLOOR_Z * K), (0, 0, 1), (ux, uy, 0))
    prof = f.createIfcRectangleProfileDef("AREA", None, f.createIfcAxis2Placement2D(f.createIfcCartesianPoint((L * K / 2, T * K / 2)), None), L * K, T * K)
    solid = styled(f.createIfcExtrudedAreaSolid(prof, ax(), D3(0, 0, 1), H * K), "brick" if where != "int" else "interior")
    wall = product("IfcWall", name.replace("_", " "), [solid], where if where != "int" else ("bag" if ox > X_SPLIT else "depot"), desc,
                   "SOLIDWALL" if where != "int" else "PARTITIONING", wpl, "SweptSolid")
    for i, o in enumerate(openings):
        typ, pts, (u0, u1, v0, v1) = opening_poly(o, off) if len(o) == 5 else opening_poly(["rect"] + list(o), 0)
        opl = place(wpl, (0, (T + 2) * K, 0), (0, -1, 0), (1, 0, 0))
        osol = f.createIfcExtrudedAreaSolid(profile(pts), ax(), D3(0, 0, 1), (T + 4) * K)
        op = f.create_entity("IfcOpeningElement", GlobalId=G(), OwnerHistory=owner, Name=f"{name} opening {i + 1}", ObjectPlacement=opl,
                             Representation=f.createIfcProductDefinitionShape(None, None, [f.createIfcShapeRepresentation(body, "Body", "SweptSolid", [osol])]),
                             PredefinedType="OPENING")
        f.createIfcRelVoidsElement(G(), owner, None, None, wall, op)
        # world box of the opening (model mm) for matching the window / door meshes
        c0 = np.array([ox + ux * u0, oy + uy * u0]); c1 = np.array([ox + ux * u1, oy + uy * u1]); nrm = np.array([-uy, ux])
        corners = [c0 - nrm * 6, c0 + nrm * (T + 6), c1 - nrm * 6, c1 + nrm * (T + 6)]
        lo = np.min(corners, 0); hi = np.max(corners, 0)
        kind = "void" if typ == "void" else ("door" if v0 <= 0 else "window")
        OPENINGS.append([op, kind, (lo[0], hi[0], lo[1], hi[1], FLOOR_Z + v0, FLOOR_Z + v1), name, i, []])
    return wall

for r in WROWS:
    name, L_ext, L, off, H, T, ops, org, ang = r
    where = "bag" if name.startswith("Baggage") else "depot"
    make_wall(name, org, ang, off, L, T, H, ops, False, where, "Brick exterior wall (thickness as modelled)")
for r in IROWS:
    name, p0, p1, H, T, ops = r
    d = np.subtract(p1, p0); L = float(np.hypot(*d)); ang = math.degrees(math.atan2(d[1], d[0]))
    make_wall(name, p0, ang, 0, L, T, H, [[o[0], o[1], o[2], o[3]] for o in ops], True, "int",
              "Brick partition" if T >= 4 else "Stud partition, plastered, oak wainscot")
say(f"walls: {len(WROWS)} exterior, {len(IROWS)} partitions, {len(OPENINGS)} openings")

# ------------------------------------------------------------------ windows and doors: model meshes sorted into their openings
def components(name):
    tm = load(name); parts = tm.split(only_watertight=False); return parts
fills = {i: [] for i in range(len(OPENINGS))}; spare = {"windows": [], "glass_win": []}
for pname in ("windows", "glass_win"):
    for comp in components(pname):
        c = comp.bounds.mean(0); best = None
        for i, (op, kind, (x0, x1, y0, y1, z0, z1), *_ ) in enumerate(OPENINGS):
            if x0 - 4 <= c[0] <= x1 + 4 and y0 - 4 <= c[1] <= y1 + 4 and z0 - 4 <= c[2] <= z1 + 30:
                best = i; break
        (fills[best] if best is not None else spare[pname]).append((pname, comp))
nfill = 0
for i, items in fills.items():
    if not items: continue
    op, kind, box, wname, idx, _ = OPENINGS[i]
    cls = "IfcDoor" if kind == "door" else "IfcWindow"
    reps = [mesh_item(trimesh.util.concatenate([c for p, c in items if p == pn]), pn) for pn in ("windows", "glass_win") if any(p == pn for p, _ in items)]
    x0, x1, y0, y1, z0, z1 = box
    e = product(cls, f"{wname.replace('_', ' ')} {'door' if cls == 'IfcDoor' else 'window'} {idx + 1}", reps,
                "bag" if (x0 + x1) / 2 > X_SPLIT else "depot", "Pullman green sash / door, as modelled",
                "DOOR" if cls == "IfcDoor" else "WINDOW")
    e.OverallHeight = float((z1 - z0) * K); e.OverallWidth = float(max(x1 - x0, y1 - y0) * K)
    f.createIfcRelFillsElement(G(), owner, None, None, op, e); nfill += 1
for pn, comps in spare.items():
    if comps:
        tm = trimesh.util.concatenate([c for _, c in comps])
        for key, part in by_building(tm).items():
            product("IfcBuildingElementProxy", "Window and door trim (" + ("glass" if pn == "glass_win" else "frames") + ")", [mesh_item(part, pn)], key)
say(f"windows/doors: {nfill} filled openings")

# ------------------------------------------------------------------ everything else from the model
SKIP = {"brick", "mortar", "interior", "windows", "glass_win"}
GROUPED = {}
for p in PJ["pieces"]:
    n = p["name"]
    if n in SKIP or not os.path.exists(os.path.join(PIECES, n + ".stl")): continue
    cls, label, ptype, keep = MAP.get(n, ("IfcBuildingElementProxy", n.replace("_", " "), None, 1))
    tm = decimate(load(n), keep)
    if n in ("platform", "track"): parts = {"site": tm}
    else: parts = by_building(tm)
    for key, part in parts.items():
        GROUPED.setdefault((cls, label, ptype, key), []).append((n, part))
for (cls, label, ptype, key), items in GROUPED.items():
    reps = [mesh_item(part, n) for n, part in items]
    product(cls, label, reps, key, "From the Rib Side Works OpenSCAD model", ptype)
say(f"model pieces: {len(GROUPED)} elements")

# ------------------------------------------------------------------ rooms (IfcSpace), plan feet from B2077
def room(name, poly_ft, h_ft, where, long=None):
    pts = [(x * FT, y * FT) for x, y in poly_ft]
    sol = f.createIfcExtrudedAreaSolid(profile(pts), ax(), D3(0, 0, 1), h_ft * FT * K)
    sp = f.create_entity("IfcSpace", GlobalId=G(), OwnerHistory=owner, Name=name, LongName=long or name, ObjectPlacement=place(None, (0, 0, FLOOR_Z * K)),
                         Representation=f.createIfcProductDefinitionShape(None, None, [f.createIfcShapeRepresentation(body, "Body", "SweptSolid", [sol])]),
                         CompositionType="ELEMENT", PredefinedType="INTERNAL")
    SPACES[where].append(sp)
LM = 98 + 1 / 12; LE = X_MAIN_E / FT; LY0 = LUNCH_Y0 / FT; LY1 = LUNCH_Y1 / FT; t = 6 / FT
room("General waiting room", [(t, t), (40.25, t), (40.25, 32 - t), (t, 32 - t)], 18.5, "depot")
room("Ticket office", [(40.25, t), (55, t), (55, 11.75), (40.25, 11.75)], 10, "depot", "Ticket office (with the track-side bay)")
room("Train order office", [(55, t), (60.25, t), (60.25, 11.75), (55, 11.75)], 10, "depot")
room("Passage", [(40.25, 11.75), (60.25, 11.75), (60.25, 21.25), (40.25, 21.25)], 10, "depot")
room("Women's toilet", [(40.25, 21.25), (49.5, 21.25), (49.5, 32 - t), (40.25, 32 - t)], 10, "depot")
room("Vestibule", [(49.5, 21.25), (60.25, 21.25), (60.25, 32 - t), (49.5, 32 - t)], 10, "depot")
room("Smoking room", [(60.25, t), (87.35, t), (87.35, 32 - t), (60.25, 32 - t)], 18.5, "depot", "Men's smoking room")
room("Lunch counter annex", [(87.35, t), (LM - t, t), (LM - t, 16), (87.35, 16)], 10, "depot")
room("Men's toilet", [(87.35, 16), (LM - t, 16), (LM - t, 32 - t), (87.35, 32 - t)], 10, "depot")
room("Lunch room", [(LM, LY0 + 0.5), (LE - 0.5, LY0 + 0.5), (LE - 0.5, 13.5), (116, 13.5), (116, LY1 - 0.5), (LM, LY1 - 0.5)], 10, "depot", "Lunch room and counter")
room("Kitchen", [(116, 13.5), (LE - 0.5, 13.5), (LE - 0.5, LY1 - 0.5), (116, LY1 - 0.5)], 9.5, "depot")
BW = X_BAG_W / FT; BY0 = BAG_Y0 / FT + 0.5; BY1 = BAG_Y1 / FT - 0.5
room("Baggage room", [(BW + 0.5, BY0), (BW + 30.58, BY0), (BW + 30.58, BY1), (BW + 0.5, BY1)], 10.5, "bag")
room("Express room", [(BW + 30.58, BY0), (BW + 47.17 - 0.5, BY0), (BW + 47.17 - 0.5, BY1), (BW + 30.58, BY1)], 10.5, "bag")
f.createIfcRelAggregates(G(), owner, None, None, depot_st, SPACES["depot"]); f.createIfcRelAggregates(G(), owner, None, None, bag_st, SPACES["bag"])

# ------------------------------------------------------------------ containment
f.createIfcRelContainedInSpatialStructure(G(), owner, None, None, CONTAIN["depot"], depot_st)
f.createIfcRelContainedInSpatialStructure(G(), owner, None, None, CONTAIN["bag"], bag_st)
f.createIfcRelContainedInSpatialStructure(G(), owner, None, None, CONTAIN["site"], site)
f.write(OUT)
say(f"wrote {OUT}: {os.path.getsize(OUT) / 1e6:.1f} MB, {len(CONTAIN['depot']) + len(CONTAIN['bag']) + len(CONTAIN['site'])} elements, "
    f"{len(SPACES['depot']) + len(SPACES['bag'])} rooms")
