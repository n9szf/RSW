# Fayette, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (evening run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from photographs and the National Register nomination.**
- The first model had the two parts the wrong way round. The 1913 addition, 24 x 48 ft with a hip roof, is the waiting room end with the bay (south); the narrower, lower part of 1874, 20 x 60 ft, is the freight end (north). Photographs of 1974 show both long sides, one of about 1950 the north end.
- Openings measured from the photographs by perspective, good to about 2 ft along the walls; 8 ft windows, 14 ft ceilings and 3 ft eaves from the nomination. Iron ventilator and two chimneys on the ridge.
- Colours: the 1950 photograph shows light walls over a dark band; drawn in the default grays.
- ESTIMATE: roof heights, partitions, furniture.
- The body shows the depot after 1913; before that only the 20 x 60 ft part stood.
- Seen from the track the left-hand end is X = 0 in the file. The version before is kept as Notes / Fayette_Depot_rev1.scad. New viewer picture: Processed, station_pictures_iowa4_2026-12-23.py.

## Built
1874 (24' x 48' addition 1913). Plan: unknown; combination passenger and freight depot. Modelled as built.

## Still standing?
yes (per NRHP 1978 and Wikipedia; current state not checked) - Jade Road, northeast of Fayette off Iowa 150, near Volga River State Recreation Area

## What is known
- Size: about 60 (original, OCR uncertain) plus 48 ft addition x about 20 (original) / 24 (addition) ft; storeys 1; material frame; colour unknown; roof hip.
- Other buildings: freight house at north end with straight roof; 3 ft roof overhang on wood braces
- Changes: 1913 addition; moved 1965 to new foundation and repainted; otherwise essentially unaltered (1974-78 NRHP)
- The CM&StP reached Fayette in 1874 and built the depot [NRHP nomination 78001219 (web)]
- 24x48 one-storey addition built 1913 [NRHP (web)]
- In 1882 Fayette became a stop on the route to Dakota Territory [NRHP (web)]
- Moved in 1965 under threat of demolition; later a museum of railroad items and local history, owned by Wayne and Gladys Rife at listing [NRHP (web)]
- Listed on the National Register 28 Dec 1978 [Wikipedia (web)]
- Line: Cedar Rapids - Calmar, between Arlington and Strawberry Point [Wikipedia (web)]

## History
The Milwaukee reached Fayette in 1874 and built a one-storey frame depot for passengers and freight, with the usual bay window so the operator could watch up and down the track. Inside, the waiting rooms and office were lined with varnished yellow pine, the floors were maple, and wood stoves kept it warm under 14-foot ceilings. A freight house sat at the north end, and in 1913 a hip-roofed addition was built on the south end. Fayette sat on the line between Cedar Rapids and Calmar, and from 1882 it was a stop on the route to Dakota Territory. In 1965 the railroad planned to tear the depot down, so it was moved to a hill near what is now the Volga River State Recreation Area and became a small museum. It was listed on the National Register in 1978 and probably still stands there.

Town: Robert Alexander, a hatter and hotel owner from Indiana, homesteaded near Fayette in 1849; the depot was built on his land. (NRHP nomination, CM StP&P Railroad Company Depot, Fayette (78001219) (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: rooms named in the NRHP nomination (waiting rooms, office with bay, passageway, baggage room, freight house in the 1913 addition); lengths ESTIMATE: from the south end, waiting room, second waiting room, office at the bay with the passage behind it, baggage room, freight room.
Interior notes from sources: Waiting rooms, office and passageway lined with varnished yellow pine boards; original maple floors there, wide plank floor in freight house; 14 ft ceilings; two chimneys serving three wood stoves; twelve large 8 ft windows; two track-side doors; three wide freight doors (one sliding, two pulley lift).
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- MPL Milwaukee Road Archives search 'Fayette' - no depot items
- NRHP nomination 78001219 - https://npgallery.nps.gov/GetAsset/deccbdba-d80b-4c6f-98d4-f72b17378b1e (web)
- Wikipedia, Fayette station (Iowa) - https://en.wikipedia.org/wiki/Fayette_station_(Iowa) (web)
- Fayette County Historical Center - https://fayettecountyhistoricalcenter.org/visit (web)
- MPL item: 9469 - Iowa Division, Timetable No. 1, 09/25/1960
- MPL item: 9470 - Iowa Division, Timetable No. 11, 09/24/1967
- MPL item: (no depot drawings found)

## Photos (not downloaded - links only)
- https://npgallery.nps.gov/GetAsset/5e995e1e-6dc8-4f63-935b-2c4fb1241bac | 1974, both long sides
- iowaz.info, "Fayette railroad history" | north end, about 1950
- https://npgallery.nps.gov/AssetDetail/NRIS/78001219 | about 1974-78 (NRHP photos) | probably public domain (US government record)

## Historical society
Fayette County Historical Center, 100 N. Walnut St, West Union - fayettehistorical@gmail.com (https://fayettecountyhistoricalcenter.org/visit). Emailed 2026-12-16.

## Files
- OpenSCAD / Fayette_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Fayette.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216c (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Fayette_Depot.glb, viewer picture Blender / Renders / Fleet / Fayette_Depot.png).

## Open question
Does the depot still stand near Volga River SRA, and who owns it now?
