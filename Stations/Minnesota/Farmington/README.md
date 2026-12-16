# Farmington, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad) from the 1919 Album of Depot Plans sheet 13, made 2026-12-16 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
1894 (after the first depot burned 25 Feb 1894); album sheet 13 / MPL 6185 dated 1898. Modelled as built, about 1900.

## Still standing?
no - torn down 1984 (stood at 400 2nd St)

## History
Farmington's first depot burned on 25 February 1894, and the Chicago, Milwaukee & St. Paul built a larger one that year. The railroad liked the design well enough to draw it up as a standard plan: the 24 by 90 foot Farmington depot appears in its 1919 Album of Depot Plans. It had a flared hip roof with cresting, two waiting rooms on either side of the agent's office and its bay window, a baggage room and a long freight room. Farmington was on the Milwaukee's Hastings and Dakota line between Hastings and Shakopee, and the same plan was used at Rosemount. The Hastings to Shakopee line was abandoned in 1979, and the Farmington depot, which stood at 400 Second Street, was torn down in 1984. Today the old Lakeville depot, moved to Farmington in 1970, stands at the Dakota County Fairgrounds.

Town: A fire in 1879 destroyed much of Farmington's first business district; the brick Exchange Bank of 1880 was built to replace one of the lost frame buildings.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (from plan (album sheet 13 room sizes)): waiting room 0-14 ft, agent's office 14-28 ft, women's waiting room 28-42 ft, baggage and express 42-54 ft, freight room 54-90 ft. Benches, stove, ticket counter and case, agent's desk at the bay, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- Annual reports 1876-1960 (text) grepped for the town
- 1919 Album of Depot Plans, sheet 13 (MPL 6185, 1898)
- MPL MilwRoad 9029 (Farmington and Rosemount depot, 1894/1906)
- CM&StP annual report 1886 (Farmington freight and passenger depot work)
- west2k - Minnesota stations, Dakota County
- AbandonedRails - Hastings to Shakopee
- Dakota County landmark report - Exchange Bank

## Historical society
Dakota County Historical Society - dakotahistory@co.dakota.mn.us - https://dakotahistory.org/contact-us/ - to send next run (5 a night)

## Files
- OpenSCAD / Farmington_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Farmington.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Farmington_Depot.glb, viewer picture Blender / Renders / Fleet / Farmington_Depot.png).

## Estimates in the model
ESTIMATE: wall and ridge heights (small album copy), window spacing, colours (RSW default gray); cresting left off.

## Open question
Farmington, MN: compare album sheet 13 / MPL 6185 (1898) with MPL 9029 (1894, 1906, Farmington and Rosemount) - was the 1894 depot built to sheet 13? Download 9029.
