# Berlin, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-20 by the nightly buildings task (run redone 21 Dec 2026); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from photographs.** The first version was a guessed 72 x 26 ft box with its ridge along the track.
- Shape: the ridge runs across the track. One broad low gable faces the track, with a smaller gable nested in its south slope and stepping out about 5 ft.
- Franklin Street front: two doors and five windows, placed from Street View (Aug 2026). They match the postcard of about 1915.
- Sizes: 54 ft along Franklin Street from the satellite view, +/- 3 ft. The 74 ft width along the track is an ESTIMATE: the postcard is cut off there and the bank has rebuilt that part.
- Heights from the photographs: eaves about 13.7 ft, ridge about 28.8 ft.
- Still ESTIMATE: north and east walls, the exact five-window band, rooms. Trim is the default dark gray (today's green is the bank's).
- Postcard: WHS image 29329, https://wisconsinhistory.org/Records/Image/IM29329. Seen only as a small public preview (Getty 1139696315), so it is linked and not saved.
- Photos: reference / Station photos web / Berlin (2 Street View pictures).
- The first version is kept as Notes / Berlin_Depot_rev1.scad.

## Built
1909. Plan: unknown (Prairie-influenced brick, no architect recorded). Modelled as built.

## Still standing?
yes - 155 W. Franklin St., Berlin (Broadway-Huron Street Historic District)

## What is known
- Size: 74 ft along the track (ESTIMATE) x 54 ft (scaled); one storey; intersecting gables; material brick with stone bands.
- Colour: unknown (default Milwaukee gray / brick).
- MPL drawings are private (in copyright) - modelling only.

## History
The first train reached Berlin, in Green Lake County, on 8 August 1857. An early depot near the Ripon road was later moved to West Franklin and South Capron Streets. The depot that still stands was built in 1909 of brick, in a style influenced by the Prairie School, with wide overhanging eaves and intersecting gables. The Wisconsin Architecture and History Inventory calls it a fine and rare Prairie-influenced depot, preserved relatively intact. No drawing has been found, so the model is scaled from photographs and its rooms are guessed. Passenger trains stopped in 1957 and freight in 1977, and the old rail yard became South Capron Street. The building stands at 155 West Franklin Street as part of the Broadway-Huron Street Historic District.

Town: Berlin's first train arrived on 8 August 1857; the city was long known for its leather tanneries. (Berlin Area Historical Society, Tales and Trails no. 19 (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-34 ft (south end), agent / ticket office 34-46 ft, freight room 46-74 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
see Rev 2 above.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad search 'Berlin' (no depot items)
- Wisconsin Historical Society AHI 48465 (web)
- Berlin Area Historical Society, Tales and Trails 19 (web)

## Photos (not downloaded - links only)
- see the sources above

## Historical society
Berlin Area Historical Society (https://berlinareahistoricalsociety.com/). Contact: historicalsocietyberlinwi@gmail.com. Status: see notes/Buildings/Historical society contacts.csv (email published).

## Files
- OpenSCAD / Berlin_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Berlin.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1220 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Berlin_Depot.glb, viewer picture Blender / Renders / Fleet / Berlin_Depot.png).

## Open question
Berlin, Wis.: the original length along the track, and the rooms (Berlin Area Historical Society may know).

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
