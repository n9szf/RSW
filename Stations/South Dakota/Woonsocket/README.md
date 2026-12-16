# Woonsocket, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
unknown (town and junction from 1883; Madison line opened 1881). Modelled about 1910.

## Still standing?
yes - depot museum (SD SHPO list); address not found

## History
Woonsocket was laid out in 1883 at a junction on the Chicago, Milwaukee & St. Paul, where the line from Madison, opened in 1881, met the railroad's lines across eastern Dakota. A branch to Wessington Springs followed in 1903. The depot's building date and size are not yet known, so this model is a best guess: a frame depot with a waiting room, the agent's office and bay, a baggage room and a freight room. The Madison to Woonsocket line was abandoned in 1972 and the Wessington Springs branch in 1979. The depot survives and is used as a museum, according to the South Dakota historic preservation office's list of surviving depots. Woonsocket is listed in the railroad's public timetables of 1943 and 1953.

Town: Woonsocket was named by C. H. Prior, the railroad's superintendent and surveyor, after his home town of Woonsocket, Rhode Island; an artesian well drilled there in 1888 was said to flow more than 8,000 gallons a minute.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-24 ft, agent's office 24-36 ft, baggage and express 36-44 ft, freight room 44-64 ft. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- Annual reports 1876-1960 (text) grepped for the town
- SD SHPO - South Dakota's Railroads (context study and surviving-depot list)
- South Dakota History 37:4 - From Razing to Restoring
- Wikipedia - Woonsocket, South Dakota

## Historical society
Woonsocket depot museum - no website found - no contact found

## Files
- OpenSCAD / Woonsocket_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Woonsocket.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Woonsocket_Depot.glb, viewer picture Blender / Renders / Fleet / Woonsocket_Depot.png).

## Estimates in the model
ESTIMATE: everything: size 24 x 64, gable roof, plate 12 ft, openings, rooms, colours (RSW default gray).

## Open question
Woonsocket, SD depot (stands, museum): address, built year, size, photos? Model all ESTIMATE.
