# Le Center, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, 1911 (as Le Sueur Center): one storey, named "Passenger & Freight Depot", with a small bay on the track side nearer the west end and eaves about 5 ft deep all round.**
- Size: 97.5 x 22.5 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Le_Sueur_Center,_Le_Sueur_County,_Minnesota,_1911,_Plate_0001.jpg
- The version before is kept as Notes / Le_Center_Depot_rev1.scad.

## Built
unknown. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
yes - near East Ottawa St, in business use

## The model
- Size: 97.5 x 22.5 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Le Center was on the Milwaukee's line from Farmington to Mankato and Wells. The wood depot still stands near its original place north of Ottawa Street and is used by a business. Older timetables call the town Le Sueur Center.

It is in the station index of the 1943 and 1953 public timetables.

Town: Le Center is the seat of Le Sueur County, whose courthouse is on the National Register.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- west2k.com, Le Sueur County stations (web)
- Wikipedia, Le Center, Minnesota (web)
- Public timetable station index (master list): 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Le_Sueur_Center,_Le_Sueur_County,_Minnesota,_1911,_Plate_0001.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Le_Center_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Le Center.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Le_Center_Depot.glb; pictures from aurora job stations75_1222
- Notes / Le_Center_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
