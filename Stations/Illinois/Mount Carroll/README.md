# Mount Carroll, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1898 plan (MPL 6299); building date not confirmed. Modelled as built, about 1900.

## Still standing?
probably not

## History
Mount Carroll is on the Milwaukee Road's Chicago to Savanna main line, first built as the Racine & Mississippi and taken into the Chicago, Milwaukee & St. Paul in the 1870s. The company's 1877 report lists a water tank here. In 1898 its Bridge and Building Department under J. U. Nettenstrom drew a 20 by 60 foot passenger depot for Mount Carroll; this model follows that size, with a best guess at the rooms: a women's waiting room, the agent's office and bay, a men's waiting room and a baggage room. Just east of town, Ashdale Junction was where the 1902 cutoff to Thomson left the main line, letting trains such as the Southwest Limited avoid Savanna. The depot is probably gone; a 2026 article calls Thomson's depot the last passenger depot left in Carroll County. The line is now worked by the Wisconsin & Southern.

Town: Shimer College was founded at Mount Carroll in 1853; its old campus is now the Campbell Center for Historic Preservation Studies.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE (passenger depot: women's waiting, office, men's waiting, baggage - the MPL 6299 plan is not yet downloaded)): women's waiting room 0-16 ft, agent's office 16-28 ft, waiting room 28-44 ft, baggage and express 44-60 ft. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- Annual reports 1876-1960 (text) grepped for the town
- MPL MilwRoad 6299 (1898 plan, not yet downloaded)
- CM&StP annual report 1877 (Mt. Carroll water tank)
- Wikipedia - Ashdale Junction, Illinois
- Shaw Local 2026 - Carroll County museums
- Wikipedia - Mount Carroll, Illinois

## Historical society
Carroll County Historical Society - cchistil@outlook.com - https://www.historyincarrollcounty.org/contact/ - sent

## Files
- OpenSCAD / Mount_Carroll_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Mount Carroll.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Mount_Carroll_Depot.glb, viewer picture Blender / Renders / Fleet / Mount_Carroll_Depot.png).

## Estimates in the model
ESTIMATE: 20 x 60 is from the plan title; roof, heights, openings, room order and lengths, colours (RSW default gray).

## Open question
Mount Carroll, IL: download MPL 6299 (1898 20 x 60 plan) for the rooms and roof; was it built, and when was it removed?
