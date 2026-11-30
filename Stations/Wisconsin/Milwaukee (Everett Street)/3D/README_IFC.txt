Milwaukee Road Union Depot, Everett Street, Milwaukee, Wisconsin - as built 1886
IFC model for Autodesk Revit (and other BIM tools) - Rib Side Works, ribsideworks@gmail.com

File: Everett_Street_1886.ifc  (IFC4, units metres, about 305,000 triangles)

What is in it
- Site: Everett Street, Milwaukee
  - Union Depot (1886)        - exterior, tower and clock, roofs, rooms, stairs, office doors
  - Power House (1889)        - building, chimney, boilers, engine, dynamos
  - Train Shed and Tracks     - shed trusses and roof, platforms, tracks
  - Site and Neighbourhood    - streets, park, trees, nearby buildings (simplified)
- Each building holds one element per material (brick, stone, roof, glass, wood, iron ...),
  named like "Union Depot (1886) - brick", with its colour.

Please note
- The model was built in OpenSCAD and comes across as mesh geometry (IfcBuildingElementProxy
  with triangulated faces). In Revit it imports as non-parametric shapes: good for viewing,
  context, sections and rendering, not for editing walls or doors as Revit families.
- Revit: Insert > Link IFC (or File > Open > IFC). Revit 2023 or newer recommended (IFC4).
- Orientation: model x runs from the east end (0) westward along the street face; y runs from
  the Everett Street face (north) south toward the tracks; z = 0 is the Everett Street sidewalk.
- Where the surviving drawings were silent, sizes are best guesses from the station drawings,
  photos and the 1894 Sanborn map. The 2D drawing set (PDF and DXF) records those decisions.
