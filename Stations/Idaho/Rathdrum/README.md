# Rathdrum, ID - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, 1932: one storey, brick veneer, 12 ft walls, eaves about 5 ft deep, a wide splayed bay on the track (west) side; from the north the rooms are baggage, waiting room, office, and a south room with a heater.**
- Size: 69 x 24.5 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Rathdrum,_Kootenai_County,_Idaho,_1932,_Plate_0002.jpg
- The version before is kept as Notes / Rathdrum_Depot_rev1.scad.

## Built
1908 (Idaho & Washington Northern). Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
yes - a private home

## The model
- Size: 69 x 24.5 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Rathdrum's depot was built in 1908 by the Idaho & Washington Northern, a lumber railroad that the Milwaukee Road took over in 1916. It has been made into a home, and was for sale in 2012.

It is in the station index of the 1943 and 1953 public timetables (marked non-agency: 1943 1953).

Town: Rathdrum is in Kootenai County, Idaho. It had 511 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- Coeur d'Alene Press, 26 January 2012, https://cdapress.com/photos/2012/jan/26/93277
- Wikipedia, list of Milwaukee Road depots https://en.wikipedia.org/wiki/Milwaukee_Road_Depot
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Rathdrum,_Kootenai_County,_Idaho,_1932,_Plate_0002.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Rathdrum_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Rathdrum.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Rathdrum_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
- Notes / Rathdrum_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
