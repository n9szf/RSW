# Lonsdale, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
about 1902-03 (plan dated January 1902; land bought 1901). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
unknown

## The model
- Size 60 x 24 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Lonsdale was created by the railroad. The Milwaukee bought its right of way here in 1901 for a line between Mankato and Farmington, and the town followed. The company's Album of Depot Plans names Lonsdale on its standard 24 x 60 ft plan of 1902, with a waiting room, an office with a bay, rooms for the agent's family and a freight room. The model follows that plan.

It is in the station index of the 1943 and 1953 public timetables.

Town: The Milwaukee Land Company developed the town site on 40 acres owned by Thomas Wilby.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: freight 0-16.5 ft; agent's rooms 16.5-29.5 ft; office 29.5-40 ft; waiting room 40-60 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. heights scaled from the sheet; the office shares its strip of the building with the agent's bedroom on the sheet, drawn here with straight partitions; ridge cresting and the fringe under the eaves left off.

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheet 31 (MPL MilwRoad 6203)
- Wikipedia, Lonsdale, Minnesota (web)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Lonsdale_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Lonsdale.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Lonsdale_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
