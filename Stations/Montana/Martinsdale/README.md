# Martinsdale, MT - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-18 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
first decade of the 1900s (exact year unknown). Plan: company standard combination passenger and freight depot, standard privy just east (Van West). Modelled as built.

## Still standing?
yes as of 2013, derelict, at the head of the town's T-plan; now unknown

## What is known
- Material modelled frame, 1 storey(s); size not found (modelled 60 x 24 ft, ESTIMATE); roof modelled gable (ESTIMATE); colour unknown (default).
- Sources: see below. MPL drawings are private (in copyright) - modelling only.

## History
Martinsdale is a tiny town just off US Highway 12, laid out as a railroad "T-town". The Milwaukee tracks ran across the top of the T, and the business street ran down the stem toward them. The Milwaukee Road depot was a standard combination passenger station and freight depot, built in the first decade of the 1900s, with a standard company privy just east of it. When historian Carroll Van West surveyed it in 1984 for the State Historic Preservation Office, it was in good shape and one of only a handful of such stations left in Montana. By 2013 part of its roof decking was gone. Whether it still stands today is not known.

Town: Charles M. Bair's Martinsdale ranch was one of the world's largest sheep ranches, at times running about 300,000 head; it is now the Charles M. Bair Family Museum. (bairfamilymuseum.org/about-us/history (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE (combination depot, no plan)): waiting room 0-18 ft, agent / ticket office 18-28 ft, freight room 28-60 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad search: no items
- Montana SHPO survey 1984 (cited by Van West, not seen)
- montanahistoriclandscape.com 15 Dec 2013, "Martinsdale's Milwaukee Road depot" (web)
- bairfamilymuseum.org (web)

## Photos (not downloaded - links only)
- https://montanahistoriclandscape.com/2013/12/15/martinsdales-milwaukee-road-depot/ (2013 and 1984; C. Van West blog, all rights reserved - ask)

## Historical society
Charles M. Bair Family Museum, Martinsdale - bairhome@mtintouch.net (https://www.bairfamilymuseum.org/visit/). Emailed 2026-12-18.

## Files
- OpenSCAD / Martinsdale_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Martinsdale.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1218 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Martinsdale_Depot.glb, viewer picture Blender / Renders / Fleet / Martinsdale_Depot.png).

## Open question
Does the Martinsdale depot still stand after 2013? Size and roof from the Van West photos.
