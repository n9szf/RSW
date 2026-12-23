# Rosemount, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
1894 (plan dated July 1894). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
no - burned July 1977

## The model
- Size 90 x 24 ft; wood frame; flared hip roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The company drew one plan in July 1894 for both Farmington and Rosemount: a long depot under a tall bell-cast roof, with a waiting room on each side of the office and a big freight room behind. The model follows that drawing. A Rosemount depot burned in July 1977. The first station here opened in 1865 with the Minnesota Central.

It is in the station index of the 1943 and 1953 public timetables.

Town: The post office was named for a town in Ireland.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: freight 0-47 ft; women's waiting room 47-62 ft; office 62-76 ft; waiting room 76-90 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. overall length read from a faded figure (about 90 ft, the same as Farmington); second freight door, town side and heights estimated; brackets simplified.

## Sources
- MPL MilwRoad 9029, passenger and freight depot for Farmington and Rosemount
- west2k.com, Dakota County stations (web)
- Wikipedia, Rosemount, Minnesota (web)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Rosemount_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Rosemount.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Rosemount_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
