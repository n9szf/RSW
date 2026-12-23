# Scranton, ND - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
about 1907-08. Plan: company standard Class A depot with living rooms, album sheet 62 (MPL 6235, 24 Dec 1906, drawn for Wakpala, S.D.), which names Scranton. Rev 2, 22 Dec 2026; the 19 Dec model was a guessed shape. A 19 Dec note that sheet 62 is West Salem is wrong: the sheet was looked at on 22 Dec.

## Still standing?
unknown

## What is known
- Size: 63 ft 6 in x 24 ft from the plan (43 ft 6 in plus a baggage room of variable length, 20 ft as drawn); one storey, gable roof, wood frame.
- Colour: unknown (default gray used).
- Changes: unknown; oral histories mention an 'original depot', suggesting it was later replaced or altered
- Interior found: rooms on the plan.
- MPL drawings are private (in copyright) - modelling only.

## History
Scranton was founded in 1907 as the Milwaukee Road built its Pacific Extension west across southwest North Dakota toward Montana. Like the other new towns on the line, it probably got one of the company's standard frame depots soon after the tracks arrived. The company's Album of Depot Plans names Scranton on two standard plans, one of 1902 and one of December 1906. The later one fits a town founded in 1907, so the model follows it. That depot has a waiting room at one end and a baggage room at the other, with the office and three rooms for the agent's family between them. Scranton was also a Milwaukee watering stop and shipped grain and local lignite coal. Local oral histories recorded in the 1970s mention the 'original depot' and a family who lived in the depot. Nothing found yet says when it closed or what happened to it.

Town: Scranton was named after Scranton, Pennsylvania, because both lay in coal-mining country; the North Dakota town mined lignite and later had briquetting and brick plants. (Wikipedia, Scranton, North Dakota - https://en.wikipedia.org/wiki/Scranton,_North_Dakota; SHSND Bowman County oral history index - https://www.history.nd.gov/archives/manuscripts/inventory/10157counties/10157%20Bowman.html)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan, x from the left as seen from the track: waiting room 0-18.5 ft, office 18.5-27.5 ft, agent's rooms 27.5-43.5 ft, baggage room 43.5-63.5 ft (its length is marked as variable on the sheet).

## ESTIMATE
wall and ridge heights, window spacing, colours. heights scaled from the sheet; the baggage room is 20 ft as drawn, but the sheet marks its length as variable; the office shares its strip with a bedroom on the sheet, drawn here with straight partitions.; colours (default gray).

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6235, Album of Depot Plans sheet 62, Standard Class A Passenger Station, drawing A-8490, 24 Dec 1906 (private reference)
- MPL MilwRoad 6203 24' X 60' Depot, Album of Depot Plans, J.U. Nettenstrom (1902) - lists Scranton, N.D.
- State Historical Society of North Dakota, Bowman County oral history tapes 20 and 21 (Scranton depot, Milwaukee Railroad) - https://www.history.nd.gov/archives/manuscripts/inventory/10157counties/10157%20Bowman.html
- Wikipedia, Scranton, North Dakota (web) - https://en.wikipedia.org/wiki/Scranton,_North_Dakota

## MPL items
- MPL MilwRoad 6203 24' X 60' Depot (1902, Album of Depot Plans, standard plan listing Scranton, N.D.)

## Photos (not downloaded - links only)
- none found

## Historical society
Pioneer Trails Regional Museum (Bowman County) (https://ptrm.org/). Contact: phone only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Scranton_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Scranton.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Scranton_Depot.glb and the viewer picture were made again on Shops, 22-23 Dec 2026.

## Open question
Any photo of the Scranton depot, to confirm it was built to sheet 62 and how long the baggage room was.
