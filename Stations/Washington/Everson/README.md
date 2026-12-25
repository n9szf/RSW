# Everson, WA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the last batch with a 1940 population (86 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, 1932: one storey, with a bay on the Bellingham & Northern (south-east) side, a small lean-to at the north-east end and a 6 ft high platform with an incline on the other side.**
- Size: 55 x 25 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Everson,_Whatcom_County,_Washington,_1932,_Plate_0001.jpg
- The version before is kept as Notes / Everson_Depot_rev1.scad.

## Built
unknown. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
unknown

## The model
- Size: 55 x 25 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Everson was on the Bellingham Bay & British Columbia, the line from Bellingham to the Canadian border at Sumas. The Milwaukee Road took it over in 1912. The timetables of 1943 and 1953 list the stop without an agent.

It is in the station index of the 1943 and 1953 public timetables (marked non-agency: 1943 1953).

Town: Everson had 292 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- Public timetables only
- Public timetable station index (master list): 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Everson,_Whatcom_County,_Washington,_1932,_Plate_0001.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Everson_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Everson.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Everson_Depot.glb; viewer picture made on Shops (Processed, station_pictures_90_2026-12-22.py)
- Notes / Everson_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
