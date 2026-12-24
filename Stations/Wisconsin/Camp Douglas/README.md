# Camp Douglas, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
unknown - Milwaukee line through about 1857-58, village laid out 1870; an earlier depot burned in a town fire (date not found). Plan: none found. Modelled as built.

## Still standing?
unknown - not found in surveys; probably gone

## What is known
- Size: unknown - modelled 64 x 24 ft ESTIMATE; storeys 1; roof hip; material frame.
- Colour: unknown (default gray used).
- Changes: A fire that started in a saloon burned Main Street and the depot; the town rebuilt (date not found). A separate freight and passenger depot and a U.S. Express office appear on a 1900s postcard.
- Interior found: unknown
- MPL drawings are private (in copyright) - modelling only.

## History
Camp Douglas began as a logging camp run by James Douglas, which cut wood to fuel the Milwaukee Road's locomotives. The settlement was first called Douglas Camp Junction. The village was laid out in 1870 and the post office opened in 1873. A local history says the Western Wisconsin Railway, building south, had to cross the Milwaukee's main line here. When the Milwaukee would not allow the crossing, the Western Wisconsin laid its track in the middle of the night. The crossing made Camp Douglas a busy junction, and a Union Depot served both roads. Postcards from about 1900-1909 show the Union Depot and a freight and passenger depot. A fire that began in a saloon later burned Main Street and the depot, and the town rebuilt. National Guard troops came by train to the state camp nearby from the 1880s; it is now Volk Field.

Town: Camp Douglas grew from a logging camp run by James Douglas that supplied firewood to fuel locomotives; it was first called Douglas Camp Junction. (Wikipedia, Camp Douglas, Wisconsin - https://en.wikipedia.org/wiki/Camp_Douglas,_Wisconsin ; Juneau County GenWeb - https://sites.rootsweb.com/~wijuneau/CampDouglas.htm)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-18.6 ft, agent / ticket office 18.6-30.6 ft, baggage and express 30.6-41.7 ft, freight room 41.7-64 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
size 64 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 7090 Olympian near Camp Douglas Wisconsin (photo; no depot items)
- Wisconsin Historical Society images IM93267, IM93268, IM99975
- PBS Wisconsin, Wisconsin Hometown Stories: Juneau County, Camp Douglas extra (web)
- Juneau County GenWeb, Camp Douglas (web)
- Wikipedia, Camp Douglas, Wisconsin (web)

## MPL items
- MPL MilwRoad 7090 Olympian near Camp Douglas Wisconsin (photo, date not checked)

## Photos (not downloaded - links only)
- Colorized postcard 'Union Depot, Camp Douglas, Wis.' (about 1900-1909; WHS - written permission needed): https://wisconsinhistory.org/Records/Image/IM93267
- Postcard 'Freight + Passenger Depot, Camp Douglas', U.S. Express office (about 1900-1909; WHS - written permission needed): https://wisconsinhistory.org/Records/Image/IM93268
- National Guardsmen on the depot platform (possibly the Union Depot) (1885; No Copyright - United States (WHS)): https://wisconsinhistory.org/Records/Image/IM99975

## Historical society
Juneau County Historical Society (Mauston). Contact: phone only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Camp_Douglas_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Camp Douglas.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Camp_Douglas_Depot.glb, viewer picture Blender / Renders / Fleet / Camp_Douglas_Depot.png).

## Open question
Which road owned the Union Depot, its build date and size, and when it burned or was razed

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures) 1957: a small gabled building at the crossing; whether it is the depot modelled is not clear. Model not changed.
