# Everett Street Union Depot 1886 -> IFC4 for Revit.  python3 make_everett_ifc.py <stl dir (feet)> <movie.py for colours> <out.ifc>
# One IfcBuildingElementProxy per (building, material), triangulated mesh, metres, with colour.
import sys, os, re, glob, numpy as np, trimesh, ifcopenshell, ifcopenshell.api as api, ifcopenshell.guid as guid

STL, MOV, OUT = sys.argv[1:4]
FT = 0.3048
COL = {}
for m in re.finditer(r'"(r_\w+)": mat\("\w+", \(([\d.]+), ([\d.]+), ([\d.]+)\)', open(MOV).read()):
    COL[m.group(1)] = tuple(float(m.group(i)) for i in (2, 3, 4))

def zone(c):
    x, y, z = c
    if -5 < x < 325 and -5 < y < 62: return "depot"
    if -160 < x < -80 and 18 < y < 82: return "power"
    if y >= 60 and -125 < x < 465 and y < 185: return "shed"
    return "site"
SITE_ONLY = {"r_ground", "r_grass", "r_paving", "r_sidewalk", "r_gravel", "r_water", "r_tree", "r_bark", "r_trunk"}
NICE = {"depot": "Union Depot (1886)", "power": "Power House (1889)", "shed": "Train Shed and Tracks", "site": "Site and Neighbourhood"}

f = ifcopenshell.file(schema="IFC4")
proj = api.run("root.create_entity", f, ifc_class="IfcProject", name="Milwaukee Road Union Depot, Everett Street, Milwaukee - 1886")
api.run("unit.assign_unit", f, length={"is_metric": True, "raw": "METERS"})
ctx = api.run("context.add_context", f, context_type="Model")
body = api.run("context.add_context", f, context_type="Model", context_identifier="Body", target_view="MODEL_VIEW", parent=ctx)
site = api.run("root.create_entity", f, ifc_class="IfcSite", name="Everett Street, Milwaukee, Wisconsin")
api.run("aggregate.assign_object", f, relating_object=proj, products=[site])
cont = {"site": site}
for k in ("depot", "power", "shed"):
    b = api.run("root.create_entity", f, ifc_class="IfcBuilding", name=NICE[k])
    api.run("aggregate.assign_object", f, relating_object=site, products=[b])
    st = api.run("root.create_entity", f, ifc_class="IfcBuildingStorey", name="Whole building (mesh)")
    api.run("aggregate.assign_object", f, relating_object=b, products=[st]); cont[k] = st
for o in [site] + [cont[k] for k in ("depot", "power", "shed")] + [f.by_type("IfcBuilding")[i] for i in range(3)]:
    api.run("geometry.edit_object_placement", f, product=o)

styles = {}
def style(g):
    if g in styles: return styles[g]
    c = COL.get(g, (0.6, 0.6, 0.6))
    s = api.run("style.add_style", f, name=g[2:])
    api.run("style.add_surface_style", f, style=s, ifc_class="IfcSurfaceStyleShading",
            attributes={"SurfaceColour": {"Name": None, "Red": c[0], "Green": c[1], "Blue": c[2]},
                        "Transparency": 0.65 if g in ("r_glass", "r_frosted") else 0.0})
    styles[g] = s; return s

n_el = 0
for p in sorted(glob.glob(os.path.join(STL, "*.stl"))):
    g = os.path.basename(p)[:-4]
    m = trimesh.load(p, force="mesh"); m.merge_vertices()
    if g in SITE_ONLY: parts = {"site": [m]}
    else:
        parts = {}
        for c in m.split(only_watertight=False):
            parts.setdefault(zone(c.bounds.mean(axis=0)), []).append(c)
    for z, cs in parts.items():
        mm = trimesh.util.concatenate(cs); mm.merge_vertices()
        v = (mm.vertices * FT).round(5); t = mm.faces + 1
        pts = f.createIfcCartesianPointList3D([tuple(map(float, r)) for r in v])
        fs = f.createIfcTriangulatedFaceSet(pts, None, True, [tuple(map(int, r)) for r in t], None)
        rep = f.createIfcShapeRepresentation(body, "Body", "Tessellation", [fs])
        el = api.run("root.create_entity", f, ifc_class="IfcBuildingElementProxy", name=f"{NICE[z]} - {g[2:]}")
        api.run("geometry.edit_object_placement", f, product=el)
        api.run("geometry.assign_representation", f, product=el, representation=rep)
        api.run("style.assign_representation_styles", f, shape_representation=rep, styles=[style(g)])
        api.run("spatial.assign_container", f, relating_structure=cont[z], products=[el])
        n_el += 1
        print(f"{g:14s} {z:6s} {len(t):8d} triangles", flush=True)
f.write(OUT)
print("wrote", OUT, n_el, "elements", os.path.getsize(OUT) // 1024 // 1024, "MB")
