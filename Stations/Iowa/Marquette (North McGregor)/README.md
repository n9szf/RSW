# Marquette, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (second run of the day); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1879 (annual report: "Depot, Round House, etc., North McGregor" $11,642.53). Modelled as built.

## Still standing?
unknown - a reconstructed depot is the Marquette Depot Museum, 216 Edgar St

## What is known
1879 annual report lists a depot and roundhouse at North McGregor; MPL 6249 "Passenger Depot at N. McGregor IA" (not yet downloaded). Line: Milwaukee Road: junction of the river line and the line west (ex McGregor Western) at the Prairie du Chien pontoon bridge; yard and roundhouse.

## History
North McGregor grew up where the Milwaukee crossed the Mississippi from Prairie du Chien. The first train crossed the new pontoon bridge in April 1874, and the town was incorporated a month later. The railroad's 1879 annual report lists a depot and roundhouse at North McGregor costing $11,642, and as late as 1920 the yard here employed some 400 people. In 1920 the townspeople voted 98 to 34 to rename North McGregor as Marquette, partly because railroad officials wanted a shorter name. The last passenger train stopped in 1960 and the pontoon bridge was taken apart in 1961. A reconstructed depot is now the Marquette Depot Museum; the model is a best guess of the 1879 depot until its drawing is read.

Town: North McGregor became Marquette in 1920, named after Father Jacques Marquette, by a vote of 98 to 34. (Guttenberg Press, "March 29 marks Marquette's 100th anniversary", 27 March 2020 (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-26 ft, agent's office 26-40 ft, baggage and express 40-60 ft, freight room 60-90 ft. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- CM&StP annual report 1879 (depot and roundhouse, North McGregor)
- MPL 6249 - Passenger Depot at N. McGregor IA
- MPL 7314 - North McGregor, Iowa Roundhouse
- MPL 7919, 7933 - Marquette, IA Yard
- MPL 6691, 6702 - Mississippi River Pontoon Bridge
- Guttenberg Press 2020 (web) - https://www.guttenbergpress.com/articles/2020/03/27/march-29-marks-marquettes-100th-anniversary
- Wikipedia, Pile-Pontoon Railroad Bridge (web) - https://en.wikipedia.org/wiki/Pile-Pontoon_Railroad_Bridge
- Travel Iowa, Marquette Depot Museum (web) - https://traveliowa.com/places/marquette-depot-museum--gift-shop-and-information-center/484
- IAGenWeb Clayton Co., Timothy Adams depot collection (web) - https://ns2.iagenweb.org/clayton/album/Adams/Depots_pg2.htm
- MPL items found: 6249 - Passenger Depot at N. McGregor IA; 7314 - North McGregor, Iowa Roundhouse; 7919 - Marquette, IA Yard; 7933 - Marquette, IA Yard; 6691 - Mississippi River Pontoon Bridge; 6702 - Mississippi River Pontoon Bridge

## Historical society
Marquette Depot Museum and Information Center - no contact found

## Files
- OpenSCAD / Marquette_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Marquette.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216b (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Marquette_Depot.glb, viewer picture Blender / Renders / Fleet / Marquette_Depot.png).

## Estimates in the model
ESTIMATE: size 90 x 26, plate 14 ft, roof form, every opening, room lengths, colours (default gray).

## Open question
Fetch MPL 6249 'Passenger Depot at N. McGregor IA': size, rooms and date of the depot; is the museum building on the old site?
