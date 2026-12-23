# Storm Lake, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (evening run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 3, 23 December 2026
**Evidence: from a company plan.**
- Plan: album sheet 129, "as built at Rockwell City, Sac City and Storm Lake", 17 January 1900 (MPL MilwRoad 6300). Size 64 x 24 ft, wood frame.
- Now the same body as Rockwell City and Sac City: flared hip roof with an upright gable at each end and one on the town side, ridge cresting, eight-sided turret with a bell-shaped roof, eave brackets, a high window (not a door) on the baggage room's town side, rooms from the plan.
- ESTIMATE: turned end for end from the sheet (REVERSED = true), only because photographs show that both sister depots were; no photograph of Storm Lake has been found. Also estimated: width, face and windows of the town-side gable, heights of the baggage room's town and end windows, town-side brackets, colours, loose furniture.
- AS_BUILT = false gives the look the sister depots had later: no turret, town-side gable or cresting, dark band below the windows.
- The separate 24 x 60 ft freight house of 1900 is left out because its sheet (MPL 6196) has not been read.
- Earlier versions: Notes / Storm_Lake_Depot_rev2.scad and _rev1.scad.

## Built
about 1899-1900. Modelled as built. Plan: album sheet 129, "as built at Rockwell City, Sac City and Storm Lake", 17 January 1900 (MPL MilwRoad 6300).

## Still standing?
unknown

## What is known
- Size and shape: see Rev 3 above.
- Other buildings: 24' x 60' freight house (CM&StP standard, 1900, also Sac City) per MPL drawing
- Changes: unknown
- CM&StP extended a branch from Rockwell City to Sac City and completed it to Storm Lake in 1899 [Hart, History of Sac County 1914, ch. XV (web)]
- Company drawings of 1900 list Storm Lake for a 24x64 depot and a 24x60 freight house [MPL Milwaukee Road Archives]
- Storm Lake's other railroad, the Illinois Central, arrived 1870; its 1915 brick depot was NRHP-listed 1990 and demolished 2013 [Wikipedia, Storm Lake station (web)]

## History
Storm Lake was an Illinois Central town first, with tracks since 1870. The Milwaukee Road came late: in 1899 it pushed a branch west from Rockwell City through Sac City and finished it at Storm Lake, giving the county seat a second railroad. The Milwaukee probably built a standard country depot and a separate freight house here around 1899-1900, the same pattern it used at Sac City and Rockwell City on the same branch. The better-known Illinois Central depot in town, a 1915 brick station, was listed on the National Register in 1990 but was torn down in 2013. Whether anything of the Milwaukee station survives is still an open question.

The company's drawing of the depot (album sheet 129, "as built at Rockwell City, Sac City and Storm Lake", 17 January 1900) gives its size, rooms and openings, and the model follows it. What became of the building is not known.

Town: The first railroad through Storm Lake was built in 1870 by the Iowa Falls & Sioux City Railroad, an Illinois Central subsidiary. (Wikipedia, Storm Lake station (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## Sources
Company documents first, then government records, then web (marked).
- MPL Milwaukee Road Archives, Milwaukee Road Drawings Collection MRAC 20, items 6300, 6196
- Hart, History of Sac County, Iowa (1914), ch. XV - https://mail.iagenweb.org/sac/history/1914_hart_hx_bios/chapter15_railroads_transportation.htm (web)
- Wikipedia, Storm Lake station - https://en.wikipedia.org/wiki/Storm_Lake_station (web)
- Travel Iowa, Buena Vista County Historical Society Museum - https://traveliowa.com/places/buena-vista-county-historical-society-museum/75 (web)
- MPL item: 6300 - 24' X 64' Depot (1900, Nettenstrom; Rockwell City, Sac City, Storm Lake)
- MPL item: 6196 - 24 X 60' Freight House (1900, Nettenstrom; Sac City, Storm Lake)
- MPL item: 9469 - Iowa Division, Timetable No. 1, 09/25/1960
- MPL item: 9470 - Iowa Division, Timetable No. 11, 09/24/1967
- MPL MilwRoad 6300, album sheet 129, "as built at Rockwell City, Sac City and Storm Lake", 17 January 1900 (company drawing, private reference)

## Photos (not downloaded - links only)
- none found

## Historical society
Buena Vista County Historical Society Museum, 214 W 5th St, Storm Lake - none found (https://www.facebook.com/BVHistorical/). Not emailed - no address published by the society itself.

## Files
- OpenSCAD / Storm_Lake_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Storm Lake.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216c (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Storm_Lake_Depot.glb, viewer picture Blender / Renders / Fleet / Storm_Lake_Depot.png).
- Notes / Storm_Lake_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rocksac2_2026-12-23.py.

## Open question
A photograph to check the model against.
