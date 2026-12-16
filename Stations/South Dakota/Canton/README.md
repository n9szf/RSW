# Canton, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1907 (MPL 6236 drawing). Modelled as built, about 1910.

## Still standing?
yes - the Canton Depot (moved 1997; events, museum, Chamber of Commerce office)

## History
The Chicago, Milwaukee & St. Paul reached Canton in 1879 and built west from here toward Chamberlain, which made the town a junction. The depot was drawn by the railroad's Bridge and Building Department in 1907. It was a large combination depot with separate men's and ladies' waiting rooms, a ticket office, an express room and a cafe, and freight was handled at the far end. This model is a best guess at its size and roof until the 1907 drawing can be checked. In the Second World War a canteen sign welcomed servicemen and their wives. Trains 11 and 22, the Sioux, ran between Madison, Wisconsin, and Canton until 5 January 1960, when they were taken off. The depot was moved to its present site in 1997 and restored, and it is now used for meetings, events, a museum and the Chamber of Commerce office.

Town: Settlers named Canton in the belief that it lay directly opposite Canton, China, on the other side of the globe.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (rooms named in sources (cafe, ladies' and men's waiting rooms, ticket office, express room, freight) - order and lengths ESTIMATE): cafe / store 0-18 ft, women's waiting room 18-34 ft, agent's office 34-46 ft, waiting room 46-64 ft, baggage and express 64-76 ft, freight room 76-100 ft. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- Annual reports 1876-1960 (text) grepped for the town
- MPL MilwRoad 6236 (1907 drawing) and 8476-8478 (not yet downloaded)
- CM&StP annual report 1959 (trains 11 and 22 discontinued 5 Jan 1960)
- SD SHPO - South Dakota's Railroads context study
- South Dakota History 37:4 - From Razing to Restoring
- Travel South Dakota - Canton Depot
- Wikipedia - Canton, South Dakota

## Historical society
Canton Depot (City of Canton / Chamber) - no historical society found - https://cantonsd.org/page/the-canton-depot - no contact found

## Files
- OpenSCAD / Canton_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Canton.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Canton_Depot.glb, viewer picture Blender / Renders / Fleet / Canton_Depot.png).

## Estimates in the model
ESTIMATE: size 26 x 100, material (frame), hip roof, plate 13 ft, every opening, room order and lengths, colours (RSW default gray).

## Open question
Canton, SD depot (1907, stands): download MPL 6236 and 8476-8478 for size, roof and room order; material frame or brick? Model all ESTIMATE.
