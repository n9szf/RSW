"""Build an IFC4 file for the Oconomowoc depot from per-paint STL exports (full size, mm).

Each RSW paint becomes one IFC element of a fitting class, with its colour, as a
triangulated mesh (IfcTriangulatedFaceSet). Units are millimetres. Usage:
    python3 stl_to_ifc.py <folder with <paint>.stl> <out.ifc>
"""
import sys, os, struct, time
import numpy as np
import ifcopenshell, ifcopenshell.api, ifcopenshell.guid

SRC, OUT = sys.argv[1], sys.argv[2]

# paint -> (IFC class, name, colour rgb 0-1, predefined type or None)
def hx(h): return tuple(int(h[i:i + 2], 16) / 255 for i in (1, 3, 5))
PARTS = {
    "stone":      ("IfcWall", "Granite walls (mortar body)", "#A39886", None),
    "walls":      ("IfcBuildingElementProxy", "Fieldstone - buff-gray granite", "#C4B9A2", None),
    "stucco":     ("IfcBuildingElementProxy", "Fieldstone - pink granite", "#B4978A", None),
    "foundation": ("IfcBuildingElementProxy", "Fieldstone - dark granite", "#8D8B86", None),
    "brick":      ("IfcBuildingElementProxy", "Lake Superior brownstone trim (sills, coping, tablet)", "#7E5A4A", None),
    "roof":       ("IfcRoof", "Slate roof", "#4F5754", None),
    "trim":       ("IfcMember", "Timber brackets and truck-shed trusses", "#A8402F", None),
    "sash":       ("IfcWindow", "Window frames and ridge cresting", "#8A4C42", None),
    "glass":      ("IfcPlate", "Glazing", "#2E4A5E", None),
    "doors":      ("IfcDoor", "Plank doors", "#8D9784", None),
    "platform":   ("IfcSlab", "Platform and soffit boards", "#77716A", None),
    "chimney":    ("IfcChimney", "Chimneys", "#7E5A4A", None),
}

def read_stl(path):
    data = open(path, "rb").read()
    if data[:5] == b"solid" and b"facet" in data[:400]:
        v = []
        for line in data.decode(errors="ignore").splitlines():
            line = line.strip()
            if line.startswith("vertex"):
                v.append([float(x) for x in line.split()[1:4]])
        tri = np.array(v, dtype=float).reshape(-1, 3, 3)
    else:
        n = struct.unpack("<I", data[80:84])[0]
        rec = np.frombuffer(data[84:84 + n * 50], dtype=np.dtype([("n", "<3f4"), ("v", "<9f4"), ("a", "<u2")]))
        tri = rec["v"].astype(float).reshape(-1, 3, 3)
    pts = tri.reshape(-1, 3)
    uniq, inv = np.unique(np.round(pts, 3), axis=0, return_inverse=True)
    faces = inv.reshape(-1, 3) + 1                     # IFC indices are 1-based
    faces = faces[(faces[:, 0] != faces[:, 1]) & (faces[:, 1] != faces[:, 2]) & (faces[:, 0] != faces[:, 2])]
    return uniq, faces                                   # stays mm (IfcOpenShell default unit is millimetre)

f = ifcopenshell.api.run("project.create_file", version="IFC4")
project = ifcopenshell.api.run("root.create_entity", f, ifc_class="IfcProject", name="Rib Side Works - Milwaukee Road stations")
ifcopenshell.api.run("unit.assign_unit", f)            # millimetres (Revit / Autodesk read the unit)
ctx = ifcopenshell.api.run("context.add_context", f, context_type="Model")
body = ifcopenshell.api.run("context.add_context", f, context_type="Model", context_identifier="Body",
                            target_view="MODEL_VIEW", parent=ctx)
site = ifcopenshell.api.run("root.create_entity", f, ifc_class="IfcSite", name="Oconomowoc, Wisconsin - 115 E. Collins St.")
bldg = ifcopenshell.api.run("root.create_entity", f, ifc_class="IfcBuilding",
                            name="Oconomowoc depot (C.M.&St.P. 1896, C. S. Frost)")
storey = ifcopenshell.api.run("root.create_entity", f, ifc_class="IfcBuildingStorey", name="Ground")
ifcopenshell.api.run("aggregate.assign_object", f, relating_object=project, products=[site])
ifcopenshell.api.run("aggregate.assign_object", f, relating_object=site, products=[bldg])
ifcopenshell.api.run("aggregate.assign_object", f, relating_object=bldg, products=[storey])
for o in (site, bldg, storey):
    ifcopenshell.api.run("geometry.edit_object_placement", f, product=o)
bldg.Description = ("RSW model, rev 7. x along the track (east to west), y = 0 town (Collins St.) side. "
                    "Shapes from MPL drawings B-2086/7/8; details from NRHP form and Tom's 28 Nov 2026 site visit. "
                    "Many sizes are estimates.")

made = []
for paint, (cls, name, col, ptype) in PARTS.items():
    p = os.path.join(SRC, paint + ".stl")
    if not os.path.exists(p) or os.path.getsize(p) < 200:
        continue
    pts, faces = read_stl(p)
    if len(faces) == 0:
        continue
    el = ifcopenshell.api.run("root.create_entity", f, ifc_class=cls, name=name)
    ifcopenshell.api.run("geometry.edit_object_placement", f, product=el)
    plist = f.createIfcCartesianPointList3D([tuple(map(float, q)) for q in pts])
    fs = f.createIfcTriangulatedFaceSet(plist, None, True, [tuple(map(int, t)) for t in faces], None)
    rep = f.createIfcShapeRepresentation(body, "Body", "Tessellation", [fs])
    ifcopenshell.api.run("geometry.assign_representation", f, product=el, representation=rep)
    style = ifcopenshell.api.run("style.add_style", f, name=name)
    r, g, b = hx(col)
    ifcopenshell.api.run("style.add_surface_style", f, style=style, ifc_class="IfcSurfaceStyleShading",
                         attributes={"SurfaceColour": {"Name": None, "Red": r, "Green": g, "Blue": b},
                                     "Transparency": 0.6 if paint == "glass" else 0.0})
    ifcopenshell.api.run("style.assign_representation_styles", f, shape_representation=rep, styles=[style])
    ifcopenshell.api.run("spatial.assign_container", f, relating_structure=storey, products=[el])
    made.append((paint, cls, len(faces)))

f.write(OUT)
for m in made:
    print("%-11s %-24s %7d triangles" % m)
print("wrote", OUT, os.path.getsize(OUT) // 1024, "KB")
