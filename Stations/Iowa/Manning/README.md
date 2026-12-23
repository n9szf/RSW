# Manning, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (second run of the day); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from a company plan.** The first version was a guess, 80 x 24 ft.
- Plan: album sheet 115, built in 1914 (MPL MilwRoad 6286).
- Size: 154 x 24 ft. Walls: wood frame. Roof: flared hip, higher over the waiting rooms.
- Estimates: the sheet cuts the long freight room short, so its two pairs of doors are placed by eye; the coal room and toilets not drawn; colours.
- Source: MPL MilwRoad 6286, album sheet 115, built in 1914 (company drawing, private reference).
- The first version is kept as Notes / Manning_Depot_rev1.scad.

## Built
1914 (MPL 6286 "Passenger Station Manning Iowa", 1914; first depot 1881). Modelled as built. Plan: album sheet 115, built in 1914 (MPL MilwRoad 6286).

## Still standing?
unknown

## What is known
new passenger station drawn 1914 (MPL 6286, elevations and floor plan, read 23 Dec 2026); line relocated 1913-15. Line: Iowa Division main line Chicago - Council Bluffs/Omaha; crossed CGW (ex-Iowa Southwestern) at Manning.

## History
The Chicago, Milwaukee & St. Paul built yards and a depot at Manning in 1881, where its line across Iowa crossed the Iowa Southwestern, later the Chicago Great Western. When the Milwaukee rebuilt its line here with the Manning trestle over the Nishnabotna (1913) and a new cut west of town (1915), it drew a new passenger station for Manning in 1914. In 1969 someone dynamited the rail on the trestle; a passenger train derailed but did not fall, and the crime was never solved. The trestle was listed on the National Register in 2020.

The company's drawing of the depot (album sheet 115, built in 1914) gives its size, rooms and openings, and the model follows it.

Town: Manning is named for Orlando Harrison Manning, a Lieutenant Governor of Iowa. (Wikipedia - Manning, Iowa (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## Sources
Company documents first, then government records, then web (marked).
- MPL 6286 Passenger Station Manning Iowa - elevations and floor plan, 1914/1919
- MPL search 'Manning' - 10 hits
- Wikipedia, Manning, Iowa (web)
- Wikipedia/mdwiki, Manning Milwaukee Railroad Trestle (web)
- Iowa Heritage items 10782, 15456 (web)
- MPL items found: 6286 - Passenger Station Manning Iowa (elevations and floor plan, 1919); 5359 - Employee Magazine Name Index p.342; 4727 - Personnel Records p.101; 4706 - Personnel Records p.80; 4897 - Personnel by Address 1985 p.135; 4834 - p.72
- MPL MilwRoad 6286, album sheet 115, built in 1914 (company drawing, private reference)

## Historical society
none found - none found

## Files
- OpenSCAD / Manning_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Manning.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216b (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Manning_Depot.glb, viewer picture Blender / Renders / Fleet / Manning_Depot.png).
- Notes / Manning_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rev100_2026-12-23.py.

## Estimates in the model
the sheet cuts the long freight room short, so its two pairs of doors are placed by eye; the coal room and toilets not drawn; colours.

## Open question
A photograph to check the model against.
