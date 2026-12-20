# Cedar Rapids, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1897-98 (begun 20 Sept 1897, opened 2 Feb 1898). Plan: Frost of Chicago (architect, per Gazette); contractor L. Wallace & Co.. Modelled as built.

## Still standing?
no - razed 1955

## What is known
- Size: 160 x 38 ft (from sources); storeys 2; roof hip; material brick.
- Colour: pressed brick with Bedford stone trim (default gray used).
- Changes: Illinois Central shared it until it left in the 1940s-50s; Milwaukee passenger service ended 1954; sold to Skogman Construction and razed March 1955 for parking.
- Interior found: Ticket office in the centre with a waiting room at each end; railroad offices upstairs. Sea-green walls, polished maple floors, red birch woodwork, own steam plant, electric and gas lights.
- MPL drawings are private (in copyright) - modelling only.

## History
Cedar Rapids had two big stations. The Milwaukee Road did not use the 1897 Union Station of the Rock Island and North Western; it built its own passenger depot on Fourth Street between First and Second Avenues SE (address 401 1st Ave SE), a block from Union Station. The depot was built in 1897-98 by L. Wallace & Co. to plans by Frost of Chicago. It was pressed brick with Bedford stone trim, 160 by 38 feet, with train sheds 195 feet long. The ticket office was in the middle with a waiting room at each end, and the second floor held railroad offices. Illinois Central trains also used it until the 1940s or early 1950s. Milwaukee trains here ran south to Ottumwa and east to Marion. Passenger service ended in 1954, and in March 1955 Skogman Construction bought the depot and pulled it down for a parking lot.

Town: Cedar Rapids had two major passenger stations: the Milwaukee depot and an 1897 Union Station of the Rock Island and North Western, about 600 feet long, razed in 1961. (Wikipedia, Cedar Rapids Union Station https://en.wikipedia.org/wiki/Cedar_Rapids_Union_Station)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (description): waiting room 0-74 ft, agent / ticket office 74-86 ft, waiting room 86-160 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
plate 24 ft, roof pitch, openings, the 80 ft train shed / canopy length, room lengths.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 7317 Cedar Rapids, Iowa Passenger Depot, ICC valuation photo (1921) (company documents)
- Cedar Rapids Gazette history column on the Milwaukee depot (newspaper, web)
- chicagorailfan.com Cedar Rapids stations (web)
- Wikipedia, Cedar Rapids Union Station (web)

## MPL items
- MPL MilwRoad 7317 Cedar Rapids, Iowa Passenger Depot - ICC valuation photo, believed public domain (1921)

## Photos (not downloaded - links only)
- ICC valuation photo of the passenger depot (1921; believed US public domain (MPL)): https://content.mpl.org/digital/bl/dmwebservices/index.php?q=dmGetItemInfo/MilwRoad/7317/json

## Historical society
none found. Contact: none found. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Cedar_Rapids_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Cedar Rapids.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Cedar_Rapids_Depot.glb, viewer picture Blender / Renders / Fleet / Cedar_Rapids_Depot.png).

## Open question
Roof form and elevations: view the 1921 ICC photo (MPL 7317) to confirm hip roof, towers and shed layout.
