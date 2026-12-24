# Delmar, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (evening run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from photographs and the National Register nomination.**
- Four photographs of the 1990s, one of each corner, were compared with the first model. Redrawn: long low hip roof over the whole 98 ft with a steep flared hip rising over the west (passenger) end, 5 ft eaves on slanting braces, vertical boards below the windows, transoms, bay with a door just west of it, two freight doors a side, wide east door (shown as before it was closed), ridge cresting (long gone, named in the nomination).
- The depot is on the south side of the track, so the freight end is on the left seen from the track. The first model had it on the left too, but with a low roof and evenly spaced openings.
- Openings and roof heights are measured from the photographs by perspective, good to about 2 ft along the walls.
- Colours: gold over maroon with a maroon roof, as the museum is painted today. Earlier colours not known.
- ESTIMATE: partitions, furniture.
- Seen from the track the left-hand end is X = 0 in the file. The version before is kept as Notes / Delmar_Depot_rev1.scad. New viewer picture: Processed, station_pictures_iowa4_2026-12-23.py.

## Built
c.1905 (moved 1914 to new concrete foundation when tracks were relocated and double-tracked). Plan: Milwaukee 'Maiden' standard plan (NRHP); 1914 drawing No. A750. Modelled as built.

## Still standing?
yes - 100 Railroad Street, Delmar, Iowa 52037 (Main St between Railroad St and Clinton Ave)

## What is known
- Size: 98 x 24 ft; storeys 1; material wood frame; vertical boards below windows, horizontal clapboard above; poured concrete foundation (1914); colour unknown; roof hip.
- Other buildings: Two-level hip roof: plain hip over east freight room, flared hip over west passenger end; iron ridge cresting (removed); one chimney. Caboose 'Elizabeth' on site.
- Changes: Cedar shingles replaced by asphalt; cresting removed; west waiting room door closed; freight floor levels made even; freight doors added/enlarged/closed; gutters replaced.
- Two railroads finished track to Delmar on the same day about an hour apart, making Delmar Junction; the Sabula, Ackley & Dakota came a year later [delmariowa.com (web)]
- Present depot c.1905, moved 1914 with track relocation and second track [NRHP nomination]
- West waiting room locally said to have been used by the Chicago & North Western [NRHP nomination]
- Last passenger train May 1971; depot vacated 1977; last freight Oct 1982 [delmariowa.com (web); NRHP]
- City bought it; restoration began 1995; NRHP listed 14 Mar 1997 (#97000308) [Wikipedia (web)]

## History
Delmar began as a junction: two railroads laid their track into town on the same day, about an hour apart, and a third line arrived a year later. In time only the Milwaukee Road was left, on its route between Chicago and Omaha. The present depot dates from about 1905 and follows a Milwaukee standard plan. It is a long one-storey wooden building, about 98 by 24 feet, with a flared hip roof over the passenger end and a plainer hip over the freight room. Inside were two waiting rooms, the agent's office with a three-window bay facing the tracks, and a big freight room. In 1914 it was moved onto a new concrete foundation when the tracks were relocated. Passenger trains stopped in 1971 and freight in 1982. The town bought the depot, restored it from 1995, and it is now the Delmar Depot Museum.

Town: Delmar was incorporated in 1876; rowdy railroad workers led the town to build a sandstone jail, the 'calaboose', finished in October 1878. (City of Delmar web site https://delmariowa.com/ (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: rooms named in the NRHP nomination (west waiting room, hall, agent's office with bay, east waiting room, freight room at the east end); lengths ESTIMATE: from the west end, waiting room, office with the hall behind it, waiting room, freight room from 52 ft.
Interior notes from sources: 12 ft ceilings; passenger rooms beaded board floor to ceiling, wider tongue-and-groove on ceilings; molding around rooms at about 5 ft; freight room horizontal boards, unfinished ceiling; 2 1/2 in floor boards; indoor plumbing never installed (NRHP).
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- MPL Iowa Division timetables 9469, 9470 (private reference)
- NRHP nomination, CMStP&P Depot - Delmar, https://npgallery.nps.gov/GetAsset/f31bc139-c48d-4f3c-b479-a908422fb455
- Wikipedia, Delmar station (web)
- City of Delmar https://delmariowa.com/ (web)
- Travel Iowa listing https://traveliowa.com/places/delmar-railroad-depot-museum/8849 (web)
- MPL item: 9469 - Iowa Division, Timetable No. 1, 09/25/1960
- MPL item: 9470 - Iowa Division, Timetable No. 11, 09/24/1967
- MPL item: 6973 - Midwest Hiawatha at Kirkland, Illinois (photo; not Delmar)
- MPL item: 5018/5135/5147 - Employee Magazine Name Index pages
- MPL item: 4815/4823 - Personnel by Address 1985
- MPL item: 5651 - Engineering Dept employee applications 1913-1916 p.9

## Photos (not downloaded - links only)
- https://www.historic-structures.com/ia/delmar/images/cmsppdd001.jpg (to 004) | National Register photographs, 1990s, large
- https://npgallery.nps.gov/AssetDetail/75c88a69-5cb1-43f0-a294-e2bf19d445d1 | NRHP nomination photos c.1996 | NPS, probably public domain (check)
- https://towns-and-nature.blogspot.com/2023/11/delmar-ia-museummilwaukee-depot.html | 2023 | blog, rights not stated

## Historical society
Delmar Railroad Depot Museum - none found (https://delmariowa.com/). Not emailed - no address published by the society itself.

## Files
- OpenSCAD / Delmar_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (gold and maroon).
- Notes / Book page - Delmar.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216c (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Delmar_Depot.glb, viewer picture Blender / Renders / Fleet / Delmar_Depot.png).

## Open question
Earlier colours. No Delmar sheet is in the album index; the 1914 drawing A-750 has not been found.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
