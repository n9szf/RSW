# Winifred, MT - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the last batch with a 1940 population (86 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, 1916: one storey, 14 ft to the eaves, named "Freight & Passenger Depot", with the bay on the track (east) side toward the south end.**
- Size: 90 x 24 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Winifred,_Fergus_County,_Montana,_1916,_Plate_0001.jpg
- The version before is kept as Notes / Winifred_Depot_rev1.scad.

## Built
about 1913 (Winifred branch). Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
unknown

## The model
- Size: 90 x 24 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Winifred was the end of the Milwaukee's branch north from Lewistown into the wheat country above the Missouri. The company's construction record says a combination freight and passenger depot was built here. No plan of it has been found, so the model uses the company's standard Class A depot of 1906, which was used at many towns farther along the line.

It is in the station index of the 1953 public timetable.

Town: Winifred had 300 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- History of Pacific Coast Extension construction, company record (Milwaukee Road Archives; Research Library)
- Public timetable station index (master list): 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Winifred,_Fergus_County,_Montana,_1916,_Plate_0001.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Winifred_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Winifred.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Winifred_Depot.glb; viewer picture made on Shops (Processed, station_pictures_90_2026-12-22.py)
- Notes / Winifred_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
