# Mount Carroll, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from a company plan.** The first version was a guess, 60 x 20 ft.
- Plan: album sheet 128, November 1898 (MPL MilwRoad 6299).
- Size: 60 x 20 ft. Walls: wood frame. Roof: steep hip with small upright gables and a dormer over the office.
- Estimates: the pair of windows in each gable left off; the chimney passes through the dormer roof as drawn; colours.
- Source: MPL MilwRoad 6299, album sheet 128, November 1898 (company drawing, private reference).
- The first version is kept as Notes / Mount_Carroll_Depot_rev1.scad.

## Built
1898 plan (MPL 6299); building date not confirmed. Modelled as built, about 1900. Plan: album sheet 128, November 1898 (MPL MilwRoad 6299).

## Still standing?
probably not

## History
Mount Carroll is on the Milwaukee Road's Chicago to Savanna main line, first built as the Racine & Mississippi and taken into the Chicago, Milwaukee & St. Paul in the 1870s. The company's 1877 report lists a water tank here. In 1898 its Bridge and Building Department under J. U. Nettenstrom drew a 20 by 60 foot passenger depot for Mount Carroll. Just east of town, Ashdale Junction was where the 1902 cutoff to Thomson left the main line, letting trains such as the Southwest Limited avoid Savanna. The depot is probably gone; a 2026 article calls Thomson's depot the last passenger depot left in Carroll County. The line is now worked by the Wisconsin & Southern.

The company's drawing of the depot (album sheet 128, November 1898) gives its size, rooms and openings, and the model follows it.

Town: Shimer College was founded at Mount Carroll in 1853; its old campus is now the Campbell Center for Historic Preservation Studies.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## Sources
Company documents first, then government records, then web (marked).
- Annual reports 1876-1960 (text) grepped for the town
- MPL MilwRoad 6299 (1898 plan, read 23 Dec 2026)
- CM&StP annual report 1877 (Mt. Carroll water tank)
- Wikipedia - Ashdale Junction, Illinois
- Shaw Local 2026 - Carroll County museums
- Wikipedia - Mount Carroll, Illinois
- MPL MilwRoad 6299, album sheet 128, November 1898 (company drawing, private reference)

## Historical society
Carroll County Historical Society - cchistil@outlook.com - https://www.historyincarrollcounty.org/contact/ - sent

## Files
- OpenSCAD / Mount_Carroll_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Mount Carroll.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Mount_Carroll_Depot.glb, viewer picture Blender / Renders / Fleet / Mount_Carroll_Depot.png).
- Notes / Mount_Carroll_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rev100_2026-12-23.py.

## Estimates in the model
the pair of windows in each gable left off; the chimney passes through the dormer roof as drawn; colours.

## Open question
A photograph to check the model against.
