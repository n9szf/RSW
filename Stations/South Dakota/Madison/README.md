# Madison, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
early 1906 (NRHP nomination); line opened 1881. Plan: stock company plans, architect unknown (NRHP); MPL Album of Depot Plans sheet 24 x 178 ft Madison (undated). Modelled as built.

## Still standing?
yes - 315 S. Egan Ave, Madison SD; Chamber of Commerce offices (NRHP 1989)

## What is known
- Size: 178 x 24 ft (from sources); storeys 1; roof hip; material brick.
- Colour: unknown (default gray used).
- Changes: Tall hip roof over passenger end, low gable over freight end with clapboard west gable; second freight room joined by an arched canopy was destroyed by a rail car in the late 1960s; passenger service ended 1953; closed 1979.
- Interior found: Plaster walls with short wainscot, plain woodwork, ticket windows intact, panelled doors with frosted glass, hardwood floors, steam radiators.
- MPL drawings are private (in copyright) - modelling only.

## History
The Milwaukee Road reached Madison in 1881. In late 1905, while the rival Dakota Central was courting Madison, the Milwaukee announced a brick depot, finished in early 1906 for about 17,000 dollars from stock company plans. It is a long one-storey brick building with a tall hip roof and wide bracketed eaves over the passenger end and a low gable over the freight end. Inside were men's and women's waiting rooms, a ticket office, a lunch room called the 'beanery', and offices for the weighmaster and station master. Passenger trains ended in 1953 and the depot closed in 1979. Local people bought it in 1989, gave it to the Chamber of Commerce, and it was listed on the National Register that year. The older frame Milwaukee depot also survives in Madison as a business.

Town: Near Madison, the Prairie Village museum keeps the chapel car 'Emmanuel', the only piece of rolling stock in South Dakota listed on the National Register, along with depots moved from Wentworth and Junius. (SD SHPO, South Dakota's Railroads https://history.sd.gov/preservation/docs/SDRailroad.pdf)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (description): women's waiting room 0-22 ft, agent / ticket office 22-36 ft, waiting room 36-66 ft, lunch room / store 66-90 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
split 90 ft brick passenger end (hip) + 88 ft frame freight end (gable), heights, openings, room lengths.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6316 24' X 178' Depot Madison, So. Dak. (no date) (company documents)
- NRHP nomination 89001719, C.M.St.P.&P. Depot at Madison, 1989 (government)
- SD SHPO South Dakota's Railroads, depot list (government)
- Wikipedia, Madison station (South Dakota) (web)

## MPL items
- MPL MilwRoad 6316 24' X 178' Depot, Madison, So. Dak., Album of Depot Plans (no date)

## Photos (not downloaded - links only)
- NRHP nomination with photos (1989; US government, public domain): https://npgallery.nps.gov/GetAsset/c4a0fbd5-a986-4f03-8b47-97ec77eb61de
- Wikipedia photo looking northwest (recent; see Commons): https://en.wikipedia.org/wiki/Madison_station_(South_Dakota)

## Historical society
Lake County Historical Society / Lake County Museum (https://www.lakecountymuseum.org/museum-info). Contact: email - history@lakecountymuseum.org (shown at https://www.lakecountymuseum.org/museum-info). Status: see notes/Buildings/Historical society contacts.csv.
Reply 2026-12-20 (Julie Breu, Lake County Museum): the Chamber of Commerce has the building and its history; no photos or plans sent. Chamber of Commerce not contacted (left for Tom).

## Files
- OpenSCAD / Madison_SD_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Madison.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Madison_SD_Depot.glb, viewer picture Blender / Renders / Fleet / Madison_SD_Depot.png).

## Open question
Confirm the MPL 24 x 178 sheet is this 1906 brick depot (or the older frame one) and get room lengths from it.
