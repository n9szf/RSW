# Wells, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1903 (MPL 6223 drawing dated 1902). Modelled as built, about 1905.

## Still standing?
yes - Wells Depot Museum, 100 1st Ave NW (NRHP 1980); lunchroom is a private house

## History
The Chicago, Milwaukee & St. Paul built this brick depot at Wells in 1903 to plans drawn in 1902 by its Bridge and Building Department under J. U. Nettenstrom. It is a one-storey building on a limestone foundation with a flared hip roof, bays on both sides for the agent, a waiting room, the agent's office in the middle and a freight room at one end. A separate brick lunchroom fed passengers and crews. Wells was a junction and for a time the repair headquarters of the Southern Minnesota Division, with about six passenger and three freight trains a day at its busiest. Passenger trains ended in the 1960s, but the depot stayed in use as a crew and yard office until about 2005. When the railroad planned to tear it down, the Wells Historical Society bought it for one dollar, restored it, and opened it as the Wells Depot Museum in 2010. It is on the National Register of Historic Places.

Town: Wells was platted in 1869 as Faribault County's first railroad town; it was named for J. W. Wells, father-in-law of the townsite promoter Clark W. Thompson.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (from description (NRHP / MHPI 1979: waiting room, office in the middle, freight room at the end) - room lengths ESTIMATE): waiting room 0-30 ft, agent's office 30-44 ft, freight room 44-80 ft. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- Annual reports 1876-1960 (text) grepped for the town
- MPL MilwRoad 6223 (1902 drawing, not yet downloaded)
- NRHP 1980 #80004263 and Minnesota Historic Properties Inventory form (1979)
- Wells Depot Museum (wellsdepotmuseum.com)
- Albert Lea Tribune - Restoring the Wells Depot
- Wikipedia - Wells, Minnesota

## Historical society
Wells Historical Society / Wells Depot Museum - whs@bevcomm.net - https://wellsdepotmuseum.com/?p=10 - sent

## Files
- OpenSCAD / Wells_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Wells.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Wells_Depot.glb, viewer picture Blender / Renders / Fleet / Wells_Depot.png).

## Estimates in the model
ESTIMATE: size 24 x 80, plate 13 ft, every opening, room lengths, lunchroom size 20 x 30 and place, shade of red.

## Open question
Wells, MN depot (1903 Nettenstrom brick): download MPL 6223 (plan + elevations) to get the true size and rooms; model sizes are ESTIMATE.
