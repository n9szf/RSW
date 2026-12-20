# Granger, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
unknown - a CM&StP depot is in a photo dated 1908. Plan: none found. Modelled as built.

## Still standing?
unknown

## What is known
- Size: unknown - modelled 48 x 24 ft ESTIMATE; storeys 1; roof hip; material frame.
- Colour: unknown (default gray used).
- Changes: unknown
- Interior found: unknown
- MPL drawings are private (in copyright) - modelling only.

## History
Granger is a small Dallas County town north-west of Des Moines that was incorporated in 1905. It was served by the Chicago, Milwaukee & St. Paul and also by the Des Moines & Central Iowa interurban, which had its own small wooden depot here. A photograph in the Iowa Heritage collection, dated 1908, shows the Milwaukee's Granger depot: a single-storey wooden building with baggage carts and a barrel beside it and a 'Granger' sign on the wall. We have not yet found when it was built, its size, or when it was torn down. In the 1930s Granger became known for the Granger Homesteads, a New Deal project that gave coal miners' families small farms and modern houses.

Town: Granger Homesteads, begun in 1934 by the federal Division of Subsistence Homesteads, gave 50 coal miners' families modern low-cost houses with land to grow much of their own food; families moved in in December 1935. (USDA National Agricultural Library exhibit, Granger Homesteads https://www.nal.usda.gov/exhibits/ipd/small/items/show/52)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): waiting room 0-16.4 ft, agent / ticket office 16.4-28.4 ft, freight room 28.4-48 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
size 48 x 24 ft, plate 12.5 ft, roof, every opening, room lengths, colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad search 'Granger' - hits are architect-name matches on other stations, no Granger, Iowa items
- Iowa Heritage Digital Collections, 'Granger, Iowa. CM & StP' https://www.iowaheritage.org/items/show/13046 (web)
- Iowa Heritage Digital Collections, 'Granger, Iowa. DMCI' (interurban depot, 1957) https://www.iowaheritage.org/items/show/13015 (web)
- USDA NAL, Granger Homesteads (web)
- Wikipedia, Granger, Iowa (web)

## MPL items
- none found

## Photos (not downloaded - links only)
- CM&StP depot at Granger, wooden, one storey, carts and barrel beside it (1908 (catalogue also says 1910-1920); educational use only (Iowa Heritage)): https://www.iowaheritage.org/items/show/13046
- Des Moines & Central Iowa (interurban) depot at Granger - not the Milwaukee (30 May 1957; educational use only (Iowa Heritage)): https://www.iowaheritage.org/items/show/13015

## Historical society
none found (Granger Public Library, 2200 Walnut St, keeps local history) (https://grangeriowa.org/library/page/history). Contact: none found. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Granger_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Granger.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Granger_Depot.glb, viewer picture Blender / Renders / Fleet / Granger_Depot.png).

## Open question
Which Milwaukee line Granger was on and when the depot was built and removed; the 1918 ICC valuation photo would settle size and form.
