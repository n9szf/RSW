# Cedar Rapids, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 3, 24 December 2026
**Evidence: photographs of 1921 (MPL MilwRoad 7317) for the look; Sanborn fire insurance map, edition 006 (corrected to about 1949), for the plan: about 129 ft long, 39.5 ft wide for 48 ft at the First Avenue end and 30.5 ft wide for the rest, a 16 ft square tower 50 ft high at the First Avenue corner on the track side, baggage room at the far end, an office bay on the track side, and a canopy about 210 ft long against the track wall and 73 ft past the end.**
- Size: 129 x 39.5 / 30.5 ft with a 16 ft square tower (scaled from the map).
- Still ESTIMATE: how many gables there were and where, the heights except the tower, the openings, the rooms except the baggage room, and the colours. The Gazette gives 160 x 38 ft; the map measures shorter, and the model follows the map.
- Source: Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Cedar_Rapids,_Linn_County,_Iowa._LOC_sanborn02597_006-24.jpg
- The version before is kept as Notes / Cedar_Rapids_Depot_rev2.scad.

## Rev 2, 23 December 2026 (replaced by Rev 3)
**Evidence: from a photograph.** The first version was a guess, 160 x 38 ft.
- Plan: none found; shape from the two photographs of 1921, size from the newspaper account.
- Size: 160 x 38 ft (Cedar Rapids Gazette), two storeys, plus the corner tower. Walls: brick on a limestone base. Roof: steep hip with brick gables along both sides and a pointed roof on the corner tower.
- Estimates: which corner the tower stood on, the side away from the street, how many gables there were, heights, openings, the train shed (195 ft long per the Gazette, its shape guessed) and the colours. The four-storey brick building beside it, marked Rock Island, is taken to be a separate building and left out.
- Source: MPL MilwRoad 7317, ICC valuation photographs, 1921.
- The first version is kept as Notes / Cedar_Rapids_Depot_rev1.scad.

## Built
1897-98 (begun 20 Sept 1897, opened 2 Feb 1898). Modelled as built. Plan: none found; shape from the two photographs of 1921, size from the newspaper account.

## Still standing?
no - razed 1955

## What is known
- Size and shape: see Rev 2 above.
- Colour: pressed brick with Bedford stone trim (default gray used).
- Changes: Illinois Central shared it until it left in the 1940s-50s; Milwaukee passenger service ended 1954; sold to Skogman Construction and razed March 1955 for parking.
- Interior found: Ticket office in the centre with a waiting room at each end; railroad offices upstairs. Sea-green walls, polished maple floors, red birch woodwork, own steam plant, electric and gas lights.
- MPL drawings are private (in copyright) - modelling only.

## History
Cedar Rapids had two big stations. The Milwaukee Road did not use the 1897 Union Station of the Rock Island and North Western; it built its own passenger depot on Fourth Street between First and Second Avenues SE (address 401 1st Ave SE), a block from Union Station. The depot was built in 1897-98 by L. Wallace & Co. to plans by Frost of Chicago. It was pressed brick with Bedford stone trim, 160 by 38 feet, with train sheds 195 feet long. The ticket office was in the middle with a waiting room at each end, and the second floor held railroad offices. Illinois Central trains also used it until the 1940s or early 1950s. Milwaukee trains here ran south to Ottumwa and east to Marion. Passenger service ended in 1954, and in March 1955 Skogman Construction bought the depot and pulled it down for a parking lot.

Photographs of 1921, taken when the government valued the railroad, show a brick building on a rock-faced limestone base, with a square clock tower at the corner under a tall pointed roof, a porch roof wrapped round it, and brick gables with stone trim on the upper floor. A fire insurance map shows the tower stood on the track side at First Avenue and measures the building 129 ft long, shorter than the newspaper said; the model follows the map for size and the photographs for looks.

Town: Cedar Rapids had two major passenger stations: the Milwaukee depot and an 1897 Union Station of the Rock Island and North Western, about 600 feet long, razed in 1961. (Wikipedia, Cedar Rapids Union Station https://en.wikipedia.org/wiki/Cedar_Rapids_Union_Station)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: named on the map where Rev 3 says so, otherwise ESTIMATE.

## ESTIMATE
how many gables there were and where, the heights except the tower, the openings, the rooms except the baggage room, and the colours. The Gazette gives 160 x 38 ft; the map measures shorter, and the model follows the map.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 7317 Cedar Rapids, Iowa Passenger Depot, ICC valuation photo (1921) (company documents)
- Cedar Rapids Gazette history column on the Milwaukee depot (newspaper, web)
- chicagorailfan.com Cedar Rapids stations (web)
- Wikipedia, Cedar Rapids Union Station (web)
- MPL MilwRoad 7317, ICC valuation photographs, 1921
- Sanborn fire insurance map, Library of Congress, on Wikimedia Commons: https://commons.wikimedia.org/wiki/File:Sanborn_Fire_Insurance_Map_from_Cedar_Rapids,_Linn_County,_Iowa._LOC_sanborn02597_006-24.jpg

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
- Notes / Cedar_Rapids_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_five2_2026-12-23.py.
- Notes / Cedar_Rapids_Depot_rev2.scad: the version before. New 3D file and viewer picture: Processed, station_pictures_tune_up_2026-12-24.py.

## Open question
A photograph of the sides not seen yet; why the Gazette says 160 ft and the map 129 ft.
