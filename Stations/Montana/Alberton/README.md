# Alberton, MT - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-17 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1908 (NRHP nomination, Wikipedia). Plan: Chicago, Milwaukee & St. Paul Railway company design, Craftsman style; no named architect. Modelled as built.

## Still standing?
yes - 701 Railroad Street, Alberton MT 59820; Alberton Community Center, owned by the Town

## What is known
- Size: not found (modelled 64 x 24 ft, ESTIMATE); material frame; roof modelled gable (ESTIMATE); colour Light grey walls, dark grey trim, bright red-orange lower wall panels (NRHP, current paint).
- Single storey, rectangular, three entry bays on north side with central bay gabled; projecting bay on south wall under eave extension [NRHP 96001603]
- Clapboard with board-and-batten gable ends, vertical beaded tongue-and-groove lower wall panels, concrete foundation [NRHP 96001603]
- Gable roof, black asphalt shingles, decorative knee braces, three interior brick chimneys [NRHP 96001603]
- Freight door on east end [NRHP 96001603]
- Passenger service ended 1961, station closed 1980; town bought depot after bankruptcy [Wikipedia Alberton station (web)]
- Early passenger trains stopped about 30 minutes daily for meals at the Beanery [NRHP]

## History
The Alberton depot was built in 1908 by the Chicago, Milwaukee & St. Paul on its Pacific Extension main line, between St. Regis and Huson. Alberton was a freight division point with a roundhouse, turntable and repair shops until electrification in 1916 made them unnecessary. Early passenger trains stopped about thirty minutes so travellers could eat at the depot's Beanery. The building is a one-storey Craftsman frame depot with a gable roof, knee braces and three brick chimneys. Passenger service ended in 1961 and the station closed in 1980. After the railroad's bankruptcy the Town of Alberton bought the depot, and it is now the community center. The NRHP nomination notes it kept its original design, materials and location, unusual in Montana.

Town: Alberton was a Milwaukee Road division point, and the railroad was the town's main employer until the shops and roundhouse were removed after 1916 electrification. (NRHP 96001603; Wikipedia Alberton station (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms: ESTIMATE (ESTIMATE): waiting room 0-20 ft, agent office 20-32 ft, baggage and express 32-42 ft, freight room 42-64 ft.
Interior notes from sources: Included a lunch room called The Beanery. Interior layout not described in NRHP text..
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- NRHP 96001603 nomination https://npgallery.nps.gov/pdfhost/docs/NRHP/Text/96001603.pdf
- https://en.wikipedia.org/wiki/Alberton_station (web)
- MPL search 'Alberton': no depot items found (only name indexes)
- MPL item: none relevant (items 5218 etc. are employee magazine name indexes; 9381 Floor Plan Observation Club Car is unrelated)

## Photos (not downloaded - links only)
- https://historicmt.org/items/show/70 (; Montana historical (historicmt.org))
- https://historicmt.org/files/show/222 (; historicmt.org)

## Historical society
Mineral County Historical Society / Museum, Superior (https://mineralmthistory.org/) - not emailed: its site gives only two members' personal addresses; mchs1976@blackfoot.net appears only on visitmt.com (for Tom).

## Files
- OpenSCAD / Alberton_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Alberton.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1217 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Alberton_Depot.glb, viewer picture Blender / Renders / Fleet / Alberton_Depot.png).

## Open question
Length x width and room layout unknown (NRHP gives none); need floor plan.
