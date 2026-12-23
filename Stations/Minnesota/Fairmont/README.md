# Fairmont, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-17 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from a company plan.** The first version was a guess, 80 x 24 ft.
- Plan: album sheet 137, drawing A-4905, 19 September 1904 (MPL MilwRoad 6308).
- Size: passenger end 58 x 26 ft; the older freight end is taken as 56 x 24 ft. Walls: wood frame. Roof: hip over the passenger end, gable over the freight end.
- Estimates: the sheet is a floor plan only, so every height and the roof slope are estimates (the roof line is dotted on the plan); the length and openings of the older freight house, which the plan cuts off; the office bay is square on the plan and slanted here; colours.
- Source: MPL MilwRoad 6308, album sheet 137, drawing A-4905, 19 September 1904 (company drawing, private reference).
- The first version is kept as Notes / Fairmont_Depot_rev1.scad.

## Built
1904 (drawing dated 19 September 1904), after the fire of July 1904; the old depot was attached as the freight end. Plan: album sheet 137, drawing A-4905, 19 September 1904 (MPL MilwRoad 6308).

## Still standing?
no - not found; West2k lists it under Stations of the Past (east side of North Avenue, north of Fifth Street); fate not stated

## What is known
- Size and shape: see Rev 2 above.
- Original Milwaukee station burned July 1904 and a new station was built; the old depot was moved slightly east and attached as a freight section [west2k, citing Freeborn County Times 9-30-1904]
- Station site: east side of North Avenue north of Fifth Street, GPS 43.657387,-94.462104 [west2k]
- Another CM&StP depot, from Welcome MN (built 1888, wood), survives as a museum at Heritage Acres in Fairmont [west2k]

## History
The Milwaukee Road station at Fairmont stood on the east side of North Avenue, north of Fifth Street. According to a 1904 newspaper cited by the West2k station site, the original depot burned in July 1904 but was not completely destroyed. A new station was then built, and the old building was moved a short way east and joined to it as the freight section.

The company's drawing of the depot (album sheet 137, drawing A-4905, 19 September 1904) gives its size, rooms and openings, and the model follows it. What became of the building is not known.

Town: Fairmont's Heritage Acres museum holds a restored 1888 Milwaukee Road depot moved from nearby Welcome. (west2k.com Martin County stations (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## Sources
Company documents first, then government records, then web (marked).
- MPL Milwaukee Road Archives item 6308
- west2k.com/mnstations/martin.shtml (web)
- fairmont.org/mchs (web)
- MPL item: 6308 - Passenger and Freight Depot Fairmont Minn., undated
- MPL MilwRoad 6308, album sheet 137, drawing A-4905, 19 September 1904 (company drawing, private reference)

## Photos (not downloaded - links only)
- none found

## Historical society
Martin County Historical Society, 304 E Blue Earth Ave, Fairmont - mchsfairmont@gmail.com (https://fairmont.org/mchs). Emailed 2026-12-17.

## Files
- OpenSCAD / Fairmont_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Fairmont.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1217 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Fairmont_Depot.glb, viewer picture Blender / Renders / Fleet / Fairmont_Depot.png).
- Notes / Fairmont_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rev100_2026-12-23.py.

## Open question
A photograph to check the model against.
