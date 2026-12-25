# Cosmopolis, WA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, 1926: one storey, 12 ft walls, named "R.R. Passenger Depot"; from the west the rooms are waiting room, office with a bay 5 ft deep, a second waiting room, and an express and freight house on a 4 ft platform.**
- Size: 85 x 24 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours. The map does not name the railroad; it is taken for the one the Milwaukee used, because the Northern Pacific depot is marked separately.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Cosmopolis,_Grays_Harbor_County,_Washington,_1926,_Plate_0009.jpg
- The version before is kept as Notes / Cosmopolis_Depot_rev1.scad.

## Built
unknown. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
unknown

## The model
- Size: 85 x 24 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Cosmopolis was a Milwaukee Road stop in Washington. It is in the timetable index for 1943 and 1953.

It is in the station index of the 1943 and 1953 public timetables (marked non-agency: 1943 1953).

Town: Cosmopolis is in Grays Harbor County, Washington. It had 1,207 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours. The map does not name the railroad; it is taken for the one the Milwaukee used, because the Northern Pacific depot is marked separately.

## Sources
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetables only
- Public timetable station index (master list): 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Cosmopolis,_Grays_Harbor_County,_Washington,_1926,_Plate_0009.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Cosmopolis_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Cosmopolis.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Cosmopolis_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
- Notes / Cosmopolis_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
