Janesville 1909 depot - IFC file for Autodesk (Revit, Navisworks, Forma) and other BIM programs.  Made 30 Nov 2026.

  Janesville_1909.ifc   IFC4, real size, metres.  Two buildings (passenger depot, baggage & express building) on one site.
    - 30 real walls (20 exterior, 10 partitions) with their 52 window / door openings cut; 26 windows and 10 doors
      from the model sit in their openings.
    - 13 rooms as spaces (waiting room, ticket office, train order office, passage, toilets, vestibule, smoking room,
      lunch counter annex, lunch room, kitchen, baggage room, express room).
    - Roofs, platform canopy, foundation, stone trim, floors, wainscot, plaster, ceilings, furniture, fittings,
      toilets, lamps, train board, clocks, signs, brick platform and track as mesh elements, coloured as in the renders.
  Revit: Insert > Link IFC (or File > Open > IFC).  Walls are 6 7/8 in thick (as modelled for printing; the 1902
  drawings show 1'-5"); the embossed brick of the printed model is not in the IFC - the walls are plain brick colour.

  To make it again after the model changes (Linux / Mac / Windows with Python):
    openscad -o ext.echo echo_walls.scad ; openscad -o int.echo echo_partitions.scad
    pip install ifcopenshell trimesh numpy-stl fast-simplification
    python make_ifc.py "<RSW>/Blender/GLB/stations/_pieces/Janesville_Station_G" ext.echo int.echo Janesville_1909.ifc
