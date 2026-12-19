# Jackson, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-18 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1875 (The Globe 1987) or 1887 - not confirmed. Plan: unknown; two-storey frame (upper floor later removed). Modelled as built.

## Still standing?
yes - moved 1987 to 59 River Street, Jackson (private storage), now one storey

## What is known
- Material modelled frame, 2 storey(s); size not found (modelled 56 x 24 ft, ESTIMATE); roof modelled hip (ESTIMATE); colour unknown (default).
- Sources: see below. MPL drawings are private (in copyright) - modelling only.

## History
Jackson's Milwaukee Road depot was a wooden building; one source says it was built in 1875, others say 1887. It was first two storeys tall, but the railroad later took off the upper floor, some time after 1940. A separate freight house just to the west was gone by 1940. In 1987 Bob Grunewald bought the depot and moved it to his property at 59 River Street, where it still stands as a storage building. The model shows it as built, with both storeys. Visitors wanting to see inside a Milwaukee depot can visit the 1898 Alpha depot, moved to the Jackson County Fairgrounds in 1959 and kept as a museum.

Town: Jackson was laid out in 1856 as Springfield beside a trading post on the Des Moines River; it was attacked in March 1857 during the Spirit Lake raids and later renamed for the county. (Wikipedia Jackson, Minnesota; jacksonmn.com (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE ground floor; upper floor (probably agent's rooms) not drawn): waiting room 0-18 ft, agent / ticket office 18-28 ft, freight room 28-56 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder. Upper floor not drawn (builder draws one floor).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad search: no items
- west2k.com/mnstations/jackson.shtml (cites The Globe 23 Feb 1987 and the 1940 Sanborn map) (web)
- Wikipedia Jackson, Minnesota (web)

## Photos (not downloaded - links only)
- https://www.west2k.com/mnpix/jacksonmilw.jpg (recent; west2k - rights unknown)

## Historical society
Jackson County Historical Society, Lakefield - jchsmn1925@gmail.com (https://www.jchsmn.org/ (email on the MNHS county society directory)). Emailed 2026-12-18.

## Files
- OpenSCAD / Jackson_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Jackson.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1218 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Jackson_Depot.glb, viewer picture Blender / Renders / Fleet / Jackson_Depot.png).

## Open question
Jackson: built 1875 or 1887, and was the removed upper floor the agent's living rooms?
