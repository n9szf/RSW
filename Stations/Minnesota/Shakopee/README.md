# Shakopee, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, edition 005: one storey, brick, 10 ft walls, eaves about 5 ft deep all round, the Milwaukee track on the north side and the Omaha Road on the south; from the west the rooms are baggage room, office and one long waiting room.**
- Size: 91 x 25.5 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Shakopee,_Scott_County,_Minnesota._LOC_sanborn04385_005-2.jpg
- The version before is kept as Notes / Shakopee_Depot_rev1.scad.

## Built
1909 (joint with the Omaha Road). Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
yes - 333 2nd Ave. W, in business use

## The model
- Size: 91 x 25.5 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A (brick body).
- MPL drawings are private (in copyright) - modelling only.

## History
The brick station at Shakopee was built in 1909 and shared by the Chicago, St. Paul, Minneapolis & Omaha and the Milwaukee. It took the place of an older frame depot, which was moved across Scott Street to serve as the freight station. The brick building still stands on Second Avenue.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: Thomas A. Holmes platted the village in 1854 and named it for Chief Shakopee II.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- west2k.com, Scott County stations (web)
- Wikipedia, Shakopee, Minnesota (web)
- Public timetable station index (master list): 1910, 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Shakopee,_Scott_County,_Minnesota._LOC_sanborn04385_005-2.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Shakopee_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Shakopee.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Shakopee_Depot.glb; pictures from aurora job stations75_1222
- Notes / Shakopee_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
