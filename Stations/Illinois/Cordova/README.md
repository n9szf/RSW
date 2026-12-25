# Cordova, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, 1906: one storey with eaves about 5 ft deep all round, no bay drawn, a plank platform at the south-east end, and tracks on both sides.**
- Size: 75 x 24 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Cordova,_Rock_Island_County,_Illinois,_1906,_Plate_0001.jpg
- The version before is kept as Notes / Cordova_Depot_rev1.scad.

## Built
unknown. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
unknown

## The model
- Size: 75 x 24 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Cordova was a Milwaukee Road stop in Illinois. It is in the timetable index for 1910, 1943 and 1953.

It is in the station index of the 1910 and 1943 and 1953 public timetables (marked non-agency: 1953).

Town: Cordova is in Rock Island County, Illinois. It had 364 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetables only
- Public timetable station index (master list): 1910, 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Cordova,_Rock_Island_County,_Illinois,_1906,_Plate_0001.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Cordova_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Cordova.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Cordova_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
- Notes / Cordova_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
