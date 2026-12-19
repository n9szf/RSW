# Melstone, MT - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-18 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
probably 1908 (track reached Melstone 30 Dec 1907). Plan: unknown; company history says standard combination depots went at the important stations. Modelled as built.

## Still standing?
no - station and rails gone; the railroad bunkhouse stands (MRHA)

## What is known
- Material modelled frame, 1 storey(s); size not found (modelled 72 x 24 ft, ESTIMATE); roof modelled gable (ESTIMATE); colour unknown (default).
- Sources: see below. MPL drawings are private (in copyright) - modelling only.

## History
Melstone grew up on the Milwaukee Road's Pacific Extension in the lower Musselshell valley. Track reached the site on 30 December 1907, and the company made it a crew base with an engine terminal and a water station, one of three engine terminals between Miles City and Harlowton. No drawing or photo of the Melstone depot turned up. It was probably one of the company's standard frame combination depots, but its size and layout are unknown. After the Milwaukee left Montana around 1980, the depot and track were removed. A railroad bunkhouse still stands, and the old grade can be followed along US 12.

Town: Melstone is said to be named for Melvin Stone, a Chicago Tribune journalist who happened to be riding beside the railroad's president when the town was named. (Wikipedia Melstone, Montana (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE (crew-change point, larger combination depot)): waiting room 0-20 ft, agent / ticket office 20-32 ft, baggage and express 32-46 ft, freight room 46-72 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- CM&StP History of the Location and Construction of the PCE, Montana 1, pp. 29-30 (milwaukeeroadarchives.com)
- MPL MilwRoad search: no items
- MRHA Places of Interest (web)
- Wikipedia Melstone, Montana (web)

## Photos (not downloaded - links only)
- none found

## Historical society
Musselshell Valley Historical Museum, Roundup - form only (https://musselshellcounty.org/?p=8413). Status: form only.

## Files
- OpenSCAD / Melstone_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Melstone.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1218 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Melstone_Depot.glb, viewer picture Blender / Renders / Fleet / Melstone_Depot.png).

## Open question
Melstone depot size and plan, and was it moved or razed after 1980?
