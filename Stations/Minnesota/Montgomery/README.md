# Montgomery, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 24 December 2026
**Evidence: Sanborn fire insurance map, edition 007 (1928 or later): one storey, with a bay on the track (south) side toward the east end.**
- Size: 86 x 23 ft, one storey (scaled from the map).
- Still ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Montgomery,_Le_Sueur_County,_Minnesota._LOC_sanborn04342_007-4.jpg
- The version before is kept as Notes / Montgomery_Depot_rev1.scad.

## Built
unknown. Plan: none found; size from the evidence in Rev 2 above.

## Still standing?
no

## The model
- Size: 86 x 23 ft, one storey (scaled from the map); see Rev 2 above.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The depot stood at the south end of First Street, where Milwaukee Avenue is now. It caught fire on the morning of Sunday, 4 March 1917, and section men were thanked in the company magazine for putting the fire out quickly.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: Montgomery is in Le Sueur County, Minnesota. It had 1,741 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 2 says so, otherwise ESTIMATE.

## ESTIMATE
roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.

## Sources
- west2k.com, Minnesota Railroad Stations Past & Present https://www.west2k.com/mnstations/lesueur.shtml
- Milwaukee Railway System Employes' Magazine, April 1917
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1910, 1943, 1953
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Montgomery,_Le_Sueur_County,_Minnesota._LOC_sanborn04342_007-4.jpg

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Montgomery_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Montgomery.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Montgomery_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
- Notes / Montgomery_Depot_rev1.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.
