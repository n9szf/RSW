# Chaska, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, edition 005: one storey, with a waiting room at the north-west end, an office with a small bay on the track side, a freight room two thirds of the length, and a platform all round.**
- Size: 72 x 20.5 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Chaska,_Carver_County,_Minnesota._LOC_sanborn04273_005-4.jpg
- The version before is kept as Notes / Chaska_Depot_rev1.scad.

## Built
1885. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
yes - moved to The Landing, near Shakopee; museum

## The model
- Size: 72 x 20.5 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Chaska's wooden depot of 1885 was moved to The Landing, a museum village near Shakopee, where it still stands.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: Chaska is in Carver County, Minnesota. It had 1,927 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- west2k.com, Minnesota Railroad Stations Past & Present https://www.west2k.com/mnstations/carver.shtml
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1910, 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Chaska,_Carver_County,_Minnesota._LOC_sanborn04273_005-4.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Chaska_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Chaska.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Chaska_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
- Notes / Chaska_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
