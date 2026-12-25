# Wahpeton, ND - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, edition 007: one storey, no bay drawn, a brick platform along the track (west) side and round the south end.**
- Size: 100 x 24 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Wahpeton,_Richland_County,_North_Dakota._LOC_sanborn06569_007-8.jpg
- The version before is kept as Notes / Wahpeton_Depot_rev1.scad.

## Built
unknown (line built about 1884). Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
unknown

## The model
- Size: 100 x 24 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Wahpeton was on the Fargo & Southern line between Ortonville and Fargo. The Milwaukee acquired that railroad in 1885.

It is in the station index of the 1943 and 1953 public timetables.

Town: Wahpeton was founded in 1869 and has North Dakota's first zoo.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- Wikipedia, Wheaton Depot (Fargo & Southern history) and Wahpeton, North Dakota (web)
- Public timetable station index (master list): 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Wahpeton,_Richland_County,_North_Dakota._LOC_sanborn06569_007-8.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Wahpeton_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Wahpeton.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Wahpeton_Depot.glb; pictures from aurora job stations75_1222
- Notes / Wahpeton_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
