# Pipestone, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-18 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
between 1892 and 1898 (replaced a small two-storey depot). Plan: unknown; 1.5 storeys at the east end, 1 storey at the west. Modelled as built.

## Still standing?
no - freight section stood until 2017-2022; site between 3rd and 4th Aves NW

## What is known
- Material modelled frame, 1.5 storey(s); size not found (modelled 64 x 24 ft, ESTIMATE); roof modelled hip (ESTIMATE); colour unknown (default).
- Sources: see below. MPL drawings are private (in copyright) - modelling only.

## History
Pipestone once had four railroads, and the Milwaukee Road was one of them. Its first depot was a small two-storey building with the agent's living quarters upstairs. Between 1892 and 1898 a new depot replaced it on the same block, between 3rd and 4th Avenues NW. The new depot was one and a half storeys at its east end and one storey at the west. The passenger part is long gone, and the freight section stood until some time between 2017 and 2022. No plan, size or colour has been found. The town's only surviving depot is the 1890 Rock Island (BCR&N) station of brick and local quartzite. A small Milwaukee depot from Airlie was moved into town in 1940 and is now a house.

Town: Native Americans have quarried pipestone there for pipes for centuries; the quarries became Pipestone National Monument in 1937. (Wikipedia Pipestone, Minnesota (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-18 ft, agent / ticket office 18-30 ft, baggage and express 30-42 ft, freight room 42-64 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder. Upper floor not drawn (builder draws one floor).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad search: no depot items
- NPS NRHP travel itinerary, Pipestone
- west2k.com/mnstations/pipestone.shtml (web)
- Wikipedia Pipestone, Minnesota (web)

## Photos (not downloaded - links only)
- https://www.west2k.com/mnpix/pipestonemilw.jpg (undated; west2k - rights unknown)

## Historical society
Pipestone County Historical Society / Pipestone County Museum - pipctymu@iw.net (https://pipestonecountymuseum.com/ (email on the MNHS county society directory)). Status: to send next run (5 a night).

## Files
- OpenSCAD / Pipestone_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Pipestone.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1218 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Pipestone_Depot.glb, viewer picture Blender / Renders / Fleet / Pipestone_Depot.png).

## Open question
Pipestone 1890s depot: year, size, rooms (Sanborn map).
