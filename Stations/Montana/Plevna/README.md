# Plevna, MT - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
1910-1916 (Class A depot of 1910, drawing WA-1461). Plan: see Sources; followed for size, rooms, roof and openings.

## Still standing?
unknown

## The model
- Size 88 x 24 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The railroad's drawing of its "Class A" depot of 1910 says it was used at Plevna and Grass Range. The agent had a living room, bedroom and kitchen behind the office. The freight end could be built longer or shorter to suit the town.

It is in the station index of the 1943 and 1953 public timetables.

Town: Plevna is in Fallon County, Montana. It had 291 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## ESTIMATE
length: the drawing gives the passenger end as 48 ft and the freight end as 40 ft "standard length", but Plevna's own may differ; the office bay is square on the drawing and slanted here; the band of upright boards left off.

## Sources
- MPL MilwRoad 9027, drawing WA-1461, Class A 1910 depot with living rooms, Plevna and Grass Range (private reference)
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Plevna_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Plevna.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Plevna_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
