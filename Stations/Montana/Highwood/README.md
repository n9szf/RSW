# Highwood, MT - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-18 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
probably 1913-14 (Harlowton - Great Falls line); not confirmed. Plan: company standard freight and passenger depot (CM&StP construction history lists Highwood) - plan not named. Modelled as built.

## Still standing?
unknown (a Geraldine history says the other depots on the branch were sold)

## What is known
- Material modelled frame, 1 storey(s); size not found (modelled 48 x 24 ft, ESTIMATE); roof modelled gable (ESTIMATE); colour unknown (default).
- Sources: see below. MPL drawings are private (in copyright) - modelling only.

## History
Highwood sits in the gulch of Highwood Creek, east of Great Falls. Cattle ranchers settled there in the 1880s, and the town takes its name from the creek, according to a 1940 newspaper series on the origins of Milwaukee Road station names. The Milwaukee built its line from Harlowton to Great Falls in 1913-14, and the company's construction history lists Highwood among the towns that got a standard freight and passenger depot. Highwood then became a grain shipping point, and its tall elevators still stand. No drawing or photo of the Highwood depot was found. A Geraldine history says every other depot on the branch was later sold, so the Highwood building may have been sold and moved or torn down.

Town: Highwood's first post office opened in 1881; the town is named for Highwood Creek. (Wikipedia Highwood, Montana (citing Roundup Record-Tribune 22 Aug 1940) (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE (standard combination layout)): waiting room 0-16 ft, agent / ticket office 16-26 ft, freight room 26-48 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- CM&StP History of the Location and Construction of the PCE, Montana 8 (milwaukeeroadarchives.com)
- MPL MilwRoad search: no depot items
- historicmt.org item 61 (Geraldine depot) (web)
- montanahistoriclandscape.com (web)
- Wikipedia Highwood, Montana (web)

## Photos (not downloaded - links only)
- none found

## Historical society
The History Museum / Cascade County Historical Society, Great Falls - form only (https://www.greatfallshistorymuseum.org/archives). Status: form only.

## Files
- OpenSCAD / Highwood_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Highwood.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1218 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Highwood_Depot.glb, viewer picture Blender / Renders / Fleet / Highwood_Depot.png).

## Open question
Which standard plan was used at Highwood, and was it sold and moved?
