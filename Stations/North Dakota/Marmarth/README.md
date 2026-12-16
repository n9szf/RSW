# Marmarth, ND - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
about 1908 (MPL 6237 drawing dated 1908). Modelled as built, about 1910.

## Still standing?
probably (a modern photo calls it shuttered and abandoned) - not confirmed

## History
Marmarth grew up in 1907-08 where the Milwaukee Road's Pacific Extension crossed the Little Missouri River, and it became a division point with a yard, roundhouse and turntable. The railroad's Bridge and Building Department drew a passenger depot for Marmarth in 1908. Its true size and layout are not yet known, so this model is a best guess: a single-storey frame depot with a waiting room, the agent's office and bay, a baggage room and a freight room. By about 1911 Marmarth was the largest Milwaukee Road town in North Dakota, with three passenger trains each way a day, and its stockyards covered about 45 acres. A modern photograph shows an old depot standing shuttered and empty; whether it is the 1908 building is not yet confirmed. The line is now part of BNSF.

Town: The town's name was made from the names of Margaret Martha Finch, a granddaughter of Milwaukee Road president Albert J. Earling.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE (the MPL 6237 floor plan is not yet downloaded)): waiting room 0-28 ft, agent's office 28-42 ft, baggage and express 42-56 ft, freight room 56-90 ft. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- Annual reports 1876-1960 (text) grepped for the town
- MPL MilwRoad 6237 (1908 drawing, not yet downloaded)
- SHSND manuscript collection 10952 (Marmarth stockyard drawings)
- Slope County - City of Marmarth
- Wikipedia - Marmarth, North Dakota

## Historical society
none found - no contact found

## Files
- OpenSCAD / Marmarth_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Marmarth.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Marmarth_Depot.glb, viewer picture Blender / Renders / Fleet / Marmarth_Depot.png).

## Estimates in the model
ESTIMATE: everything: size 24 x 90, one storey, hip roof, plate 13 ft, openings, rooms, colours (RSW default gray).

## Open question
Marmarth, ND depot (1908 division point): download MPL 6237 (plan + elevations); does the depot still stand? Model all ESTIMATE.
