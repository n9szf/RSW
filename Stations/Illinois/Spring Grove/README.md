# Spring Grove, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the last batch with a 1940 population (86 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
about 1900 (plan dated September 1900). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
unknown

## The model
- Size 48 x 20 ft; wood frame, two storeys; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
In September 1900 the company drew a 20 x 48 ft depot for seven towns on its new lines in northern Illinois and southern Wisconsin, with Spring Grove first on the list. It has a waiting room, an office with a square bay, and a freight room. The gables and the lower walls are covered in upright boards, and a row of cresting runs along the ridge. The model follows that drawing.

It is in the station index of the 1910 and 1943 public timetables.

Town: Spring Grove had 209 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: freight 0-20 ft; office 20-31.4 ft; waiting room 31.4-48 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. heights scaled from the sheet; the bay is square on the sheet and slanted here; the bands of upright boards along the bottom and in the gables are left off.

## Sources
- MPL MilwRoad 6201, Album of Depot Plans sheet 29, Sept 1900 (private reference)
- Public timetable station index (master list): 1910, 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Spring_Grove_IL_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Spring Grove.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Spring_Grove_IL_Depot.glb; viewer picture made on Shops (Processed, station_pictures_90_2026-12-22.py)
