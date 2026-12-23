# Sac City, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 4, 23 December 2026
- AS_BUILT = false now also draws the dark band below the windows seen in the photograph; REVERSED switches the end-for-end turn. As built, the model is unchanged. The version before is kept as Notes / Sac_City_Depot_rev3.scad.

## Rev 3, 23 December 2026
**Evidence: from a company plan and a photograph.**
- Redrawn from album sheet 129 (MPL MilwRoad 6300): flared hip roof with an upright gable at each end, a third gable on the town side, ridge cresting, and an eight-sided turret with a bell-shaped roof standing on the office bay (it was a plain square one).
- Openings, eave brackets, chimneys and roof lines scaled from the elevations; the baggage room's town side has a high window, not a door. Rooms from the plan, with the passage along the town wall, the ticket counter and the stove between office and women's room.
- AS_BUILT = false leaves off the turret, town-side gable and cresting.
- The Koob photograph (1940s-50s cars, 159 px wide) confirms the plan: end gable with paired windows, two windows in the end, chimneys. It shows the waiting room end on the left with the town side to its right, so the building stood end for end the other way from the sheet, and the model is turned to match. By then the turret, the town-side gable and the cresting were gone.
- In the photograph the walls are light with a dark band below the windows; the model keeps the default gray.
- The model is as built; set AS_BUILT = false for the later look. The version before is kept as Notes / Sac_City_Depot_rev2.scad.

## Built
about 1900 (line opened 1899; MPL standard plan dated 1900 lists Sac City). Plan: Milwaukee standard 24 x 64 ft depot, J. U. Nettenstrom, 1900 (MPL 6300), also built at Rockwell City and Storm Lake. Modelled as built.

## Still standing?
unknown

## What is known
- Size: 64 x 24 ft (from sources); storeys 1; roof hip; material frame.
- Colour: unknown (default gray used).
- Changes: A separate 24 x 60 ft freight house was also drawn (MPL 6196). Later history not found.
- Interior found: rooms on the plan
- MPL drawings are private (in copyright) - modelling only.

## History
Sac City already had a Chicago & North Western line when the Milwaukee Road built a branch west from Rockwell City in 1899, through Sac City and on to Storm Lake. The county history of 1914 gives the Milwaukee about 19 miles of track in Sac County. The Milwaukee's Album of Depot Plans includes a 24 by 64 foot depot drawn in 1900 by J. U. Nettenstrom and built at Rockwell City, Sac City and Storm Lake, plus a 24 by 60 foot freight house for Sac City. A later photo by Basil Koob shows a single-storey wooden depot with the Chicago, Milwaukee, St. Paul and Pacific name. The Milwaukee still listed Sac City in its 1960s Iowa Division timetables. When the depot closed or came down was not found.

Town: Sac City was platted in 1855 and named for the Sac (Sauk) people. (Wikipedia, Sac City, Iowa https://en.wikipedia.org/wiki/Sac_City,_IA)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan, from the left-hand end seen from the track: baggage room, women's waiting room, office, men's waiting room.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
Width, face and windows of the town-side gable (the sheet shows it only from the side); heights of the baggage room's town and end windows; town-side brackets; colours; loose furniture.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6300 24' x 64' Depot (1900) (company documents)
- MPL MilwRoad 6196 24 x 60' Freight House (company documents)
- MPL MilwRoad 9469/9470 Iowa Division timetables 1960, 1967 (company documents)
- History of Sac County 1914, ch. 15 railroads, IAGenWeb (book, web)
- IowaHeritage.org Basil Koob photo (web)
- Wikipedia, Sac City (web)

## MPL items
- MPL MilwRoad 6300 24' X 64' Depot, J.U. Nettenstrom, Album of Depot Plans - Rockwell City, Sac City, Storm Lake (1900)
- MPL MilwRoad 6196 24 X 60' Freight House (Sac City)

## Photos (not downloaded - links only)
- Single-storey wooden Milwaukee depot with cars (unknown (Basil W. Koob photo); educational use only): https://www.iowaheritage.org/items/show/14298

## Historical society
Sac City Museum (City of Sac City) (https://saccity.city/museum/). Contact: phone only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Sac_City_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Sac City.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Sac_City_Depot.glb, viewer picture Blender / Renders / Fleet / Sac_City_Depot.png).

## Open question
Date the depot closed or was removed. (That it was the 24 x 64 plan is confirmed by the photograph, 23 Dec 2026.)
