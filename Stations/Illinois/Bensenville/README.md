# Bensenville, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, edition 002 (1928 or later): one storey, named "Passenger Depot", under a hip roof with eaves about 5.5 ft deep, a bay on the track side and a second, wider one on the town side.**
- Size: 57.6 x 20 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Bensenville,_Dupage_County,_Illinois._LOC_sanborn01731_002-2.jpg
- The version before is kept as Notes / Bensenville_Depot_rev1.scad.

## Built
unknown. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
no - Metra station on the line today

## The model
- Size: 57.6 x 20 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Bensenville grew up along the Milwaukee's line west from Chicago in 1873, and later had one of the railroad's largest freight yards beside it. Suburban trains still stop in the village.

It is in the station index of the 1943 and 1953 public timetables.

Town: The village is named for Bensen in Germany and was first called Tioga.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- Wikipedia, Bensenville, Illinois and Bensenville station (web)
- Public timetable station index (master list): 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Bensenville,_Dupage_County,_Illinois._LOC_sanborn01731_002-2.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Bensenville_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Bensenville.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Bensenville_Depot.glb; pictures from aurora job stations75_1222
- Notes / Bensenville_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
