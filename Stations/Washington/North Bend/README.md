# North Bend, WA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, 1911: one storey, 12 ft walls, with a waiting room 20 ft long at the west end, an office with a bay 5 ft deep on the track side, and a freight room 25 ft long; the rooms are named on the map.**
- Size: 56.4 x 22.5 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_North_Bend,_King_County,_Washington,_1911,_Plate_0002.jpg
- The version before is kept as Notes / North_Bend_Depot_rev1.scad.

## Built
about 1911. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
unknown

## The model
- Size: 56.4 x 22.5 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
North Bend was on the Milwaukee's branch from Cedar Falls down the Snoqualmie Valley to Everett. The company's construction record says a standard one-storey frame combination depot was built here. The 1943 and 1953 timetables list it without an agent.

It is in the station index of the 1943 and 1953 public timetables (marked non-agency: 1943 1953).

Town: The town was first platted as Snoqualmie in February 1889 and was renamed after the railroad complained of confusion.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- Wikipedia, North Bend, Washington (web)
- Milwaukee Road, history of Pacific Coast Extension construction (Valuation Dept., Michael Sol Collection), Research Library
- Public timetable station index (master list): 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_North_Bend,_King_County,_Washington,_1911,_Plate_0002.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / North_Bend_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - North Bend.md, Notes / Story.json (viewer)
- Blender / GLB / stations / North_Bend_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
- Notes / North_Bend_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
