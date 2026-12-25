# Sumas, WA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, 1932: one storey, named "Chicago Milwaukee & St. Paul R.R. Depot", with a waiting room 24 ft long at the north end, an office with a splayed bay on the track side, and a freight house 69 ft long.**
- Size: 114 x 24 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Sumas,_Whatcom_County,_Washington,_1932,_Plate_0002.jpg
- The version before is kept as Notes / Sumas_Depot_rev1.scad.

## Built
unknown. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
unknown

## The model
- Size: 114 x 24 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Sumas was the north end of the Bellingham Bay & British Columbia, at the Canadian border. The Milwaukee Road took over that line in 1912.

It is in the station index of the 1943 and 1953 public timetables.

Town: Sumas was incorporated in 1891 and was known for its rodeo, the Sumas Roundup.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- Wikipedia, Sumas, Washington (web)
- Public timetable station index (master list): 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Sumas,_Whatcom_County,_Washington,_1932,_Plate_0002.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Sumas_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Sumas.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Sumas_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
- Notes / Sumas_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
