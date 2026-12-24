# Armour, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-18 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
about 1886 (line opened Oct 1886). Plan: unknown; two-storey depot with the agent living upstairs (armoursd.com). Modelled as built.

## Still standing?
no (probably) - the 1886 section house is the only railroad building left (moved to the Douglas County Museum)

## What is known
- Material modelled frame, 2 storey(s); size not found (modelled 50 x 24 ft, ESTIMATE); roof modelled gable (ESTIMATE); colour unknown (default).
- Sources: see below. MPL drawings are private (in copyright) - modelling only.

## History
The Milwaukee's line reached Armour in October 1886. For a while Armour was the end of the track, and by 1889 eight trains a day came and went. A roundhouse, turntable and stockyards grew up around it. The depot stood near Main and Mill Street. It was two storeys tall, and the agent lived upstairs, a common arrangement on prairie branch lines. The line closed in 1972, and the depot is probably gone. The one railroad building left is the 1886 section house, now the Railroad House at the Douglas County Museum Complex.

Town: Armour is named after meatpacker Philip D. Armour, a director of the railroad; the town never had a packing plant. (Wikipedia Armour, South Dakota (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE ground floor; agent's living rooms upstairs (armoursd.com) not drawn): waiting room 0-16 ft, agent / ticket office 16-26 ft, freight room 26-50 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder. Upper floor not drawn (builder draws one floor).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad search: no depot items
- HMdb 313620 Railroad House marker (web)
- armoursd.com history (web)
- Wikipedia Armour, South Dakota (web)

## Photos (not downloaded - links only)
- none found

## Historical society
Douglas County Historical Society / Douglas County Museum Complex (https://www.museumsusa.org/museums/info/8494). Status: none found.

## Files
- OpenSCAD / Armour_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Armour.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1218 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Armour_Depot.glb, viewer picture Blender / Renders / Fleet / Armour_Depot.png).

## Open question
Any photo of the two-storey Armour depot, and when was it removed?

## Compared with photographs, 23 Dec 2026
Flickr album 'South Dakota Milwaukee Depots': the section house, not the depot. Model not changed.
