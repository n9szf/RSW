# East Moline, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
1898 plan (J. U. Nettenstrom). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
unknown

## The model
- Size 26 x 16 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The company's Album of Depot Plans has a sheet drawn for East Moline in November 1898: a tiny 16 x 26 ft passenger depot with one waiting room and an office with a bay. The model follows that sheet.

It is in the station index of the 1910 and 1943 public timetables.

Town: East Moline was incorporated in April 1907 and is one of the Quad Cities.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: office 0-11.4 ft; waiting room 11.4-26 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. bay put on the track side as on the sheet (the earlier Standard_02 model has it on the town side).

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheet 2
- Wikipedia, East Moline, Illinois (web)
- Public timetable station index (master list): 1910, 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / East_Moline_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - East Moline.md, Notes / Story.json (viewer)
- Blender / GLB / stations / East_Moline_Depot.glb; pictures from aurora job stations75_1222
