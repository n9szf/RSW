# Council Bluffs, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from photographs of all four sides**, one of them from the air, and the National Register form. The first version was a guessed 130 x 32 ft box.
- Shape: waiting-room block 72 x 31.5 ft and baggage block 57 x 25 ft in line, joined by an open breezeway, all under red tile hip roofs; twelve-sided two-storey tower on the track side; drive-through porch with three arches on the street side. 152 ft over the roofs.
- Heights: eaves 13 ft, main ridge 29 ft, tower about 37 ft. Sizes +/- 1 ft.
- Drawn as built, with the breezeway open. It was bricked in in 1954, so the Milwaukee Road trains of 1939-1954 saw it open.
- Still ESTIMATE: the exact ends of the breezeway and the baggage room openings (+/- 3 ft), openings behind the porch, rooms. The rooftop ROCK ISLAND LINES sign is left off.
- Photos: reference / Station photos web / Council Bluffs (6).
- The first version is kept as Notes / Council_Bluffs_Depot_rev1.scad.

## Built
1899 (Rock Island union depot; the Milwaukee used it from about 1939). Milwaukee's own earlier depot about 1882 (MPL proposed-depot drawings ca. 1882, revised 1918). Plan: CRI&P Chief Engineer with John Volk & Co. (NRHP); Romanesque Revival. Modelled as built.

## Still standing?
yes - 1512 South Main Street, Council Bluffs; RailsWest Railroad Museum (Historical Society of Pottawattamie County), NRHP 1995

## What is known
- Size: about 147 ft long over the walls (scaled, see Rev 2); storeys 1 with a two-storey tower; roof hip, red tile; material brick.
- Colour: dark red rough-faced brick lower wall, pale yellow / light buff pressed brick above, pink granite sills, buff terra-cotta trim, red tile roof (used).
- Changes: Breezeway filled in with brick in 1954 and a door cut between the waiting rooms; later the women's waiting room became offices and the men's room freight space. Roof tile fire damage repaired in the 1980s. Now a museum.
- Interior found: Two one-storey masses under one big red-tile hipped roof with an open breezeway between them. Larger mass: men's and women's waiting rooms at either end with a central ticket office opening into both; marble tile finish in the waiting rooms, toilets in white enamel and brass, steam heat, electric light. Smaller mass: baggage room. Track side has a two-storey bay tower with a 12-sided roof; porte-cochere on the street side.
- MPL drawings are private (in copyright) - modelling only.

## History
The Chicago, Milwaukee & St. Paul reached Council Bluffs in 1882, on the Iowa side of the Missouri River across from Omaha. The company drew up plans for its own depot and shelter shed, and its station stood at Main Street and 16th Avenue. It is not certain that the drawn design is the one that was built. In the late 1930s the Milwaukee gave up its own depot and moved its trains a block away into the Rock Island depot, built in 1899 to replace an older frame station. It is a Romanesque building of red and buff brick with pink granite trim under a massive red-tile hipped roof, with a two-storey bay tower facing the tracks. Milwaukee trains such as the Arrow and the Midwest Hiawatha stopped here until passenger service ended about 1970. After the Rock Island shut down in 1980 the building stood empty until the Historical Society of Pottawattamie County leased it in 1985. It is now the RailsWest Railroad Museum and is on the National Register.

Town: Council Bluffs takes its name from the 1804 council between the Lewis and Clark expedition and Otoe and Missouria leaders, held on the bluffs on the other side of the Missouri River. (Wikipedia, Council Bluffs, Iowa - https://en.wikipedia.org/wiki/Council_Bluffs,_Iowa)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (description): waiting room 0-29 ft, ticket office 29-46 ft, second waiting room 46-72 ft, breezeway 72-90 ft, baggage 90-147 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
See Rev 2 above.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 8521 Council Bluffs Depot (1882; 1918) - catalogue note on location and on the move to the CRI&P depot
- MPL MilwRoad 8514-8520 Council Bluffs proposed depot sections, elevations, windows, shelter shed (ca. 1882)
- NRHP nomination, Chicago, Rock Island & Pacific Passenger Depot, Council Bluffs, ref 95000856 - https://npgallery.nps.gov/GetAsset/038e79d0-8586-430c-b9f1-3e5f9146fc46
- Historical Society of Pottawattamie County, History of the Rock Island Depot (web) - https://www.thehistoricalsociety.org/h/history-of-rock-island-depot.html
- Wikipedia, RailsWest Railroad Museum (web) - https://en.wikipedia.org/wiki/RailsWest_Railroad_Museum

## MPL items
- MPL MilwRoad 8521 Council Bluffs Depot (1882; 1918)
- MPL MilwRoad 8514 Council Bluffs Proposed Depot Cross Section and End View (ca. 1882)
- MPL MilwRoad 8515 Council Bluffs Proposed Depot Side Elevation (ca. 1882)
- MPL MilwRoad 8516 Council Bluffs Proposed Depot Transverse Section (ca. 1882)
- MPL MilwRoad 8517 Council Bluffs, IA Depot Windows and Doors (ca. 1882)
- MPL MilwRoad 8518 Council Bluffs Depot Frames for Gables (ca. 1882)
- MPL MilwRoad 8519 Council Bluffs Depot Cables, Windows, Brackets (ca. 1882)
- MPL MilwRoad 8520 Council Bluffs Depot Shelter Shed (ca. 1882)

## More photos (links)
- Rock Island depot / RailsWest Museum, exterior (modern; waymarking.com user photos, rights reserved): https://www.waymarking.com/waymarks/WMXYXZ_RailsWest_Museum_Council_Bluffs_IA
- NRHP nomination photos (in nomination PDF) (about 1995; public domain (US government record)): https://npgallery.nps.gov/AssetDetail/NRIS/95000856

## Historical society
Historical Society of Pottawattamie County (RailsWest Railroad Museum) (https://www.thehistoricalsociety.org/). Contact: form only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Council_Bluffs_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Council Bluffs.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Council_Bluffs_Depot.glb, viewer picture Blender / Renders / Fleet / Council_Bluffs_Depot.png).

## Open question
Which end was the women's waiting room, and whether the Milwaukee's own 1882 depot at Main St and 16th Ave matched the MPL drawings.
