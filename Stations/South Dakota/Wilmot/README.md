# Wilmot, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, 1910: named "R.R. Station", the north-west end two storeys, the rest one storey, with a small bay on the north-east side at the joint.**
- Size: 71 x 24.5 ft: two storeys for 31 ft, one storey for 40 ft (scaled from the map).
- Still ESTIMATE: heights, roof shapes, every door and window (they follow the company's combination depots with rooms upstairs), room lengths and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Wilmot,_Roberts_County,_South_Dakota,_1910,_Plate_0001.jpg
- The version before is kept as Notes / Wilmot_Depot_rev1.scad.

## Built
unknown. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
no record found of it standing (not on the state list)

## The model
- Size: 71 x 24.5 ft: two storeys for 31 ft, one storey for 40 ft (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Wilmot was a Milwaukee Road stop in South Dakota. It is in the timetable index for 1943 and 1953.

It is in the station index of the 1943 and 1953 public timetables.

Town: Wilmot is in Roberts County, South Dakota. It had 628 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
heights, roof shapes, every door and window (they follow the company's combination depots with rooms upstairs), room lengths and colours.

## Sources
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetables only
- Public timetable station index (master list): 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Wilmot,_Roberts_County,_South_Dakota,_1910,_Plate_0001.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Wilmot_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Wilmot.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Wilmot_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
- Notes / Wilmot_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
