# Lytton, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
1900 (plan dated January 1900, "as built"). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
unknown

## The model
- Size 60 x 24 ft; wood frame, two storeys; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The company's Album of Depot Plans shows this 24 x 60 ft depot "with living rooms", as built at Lytton and seven other places. The agent's family lived upstairs, over the waiting room and office, behind a two-storey bay with a gable. The one-storey freight room joins at the side. The model follows that sheet.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: The town was named for the English author Edward Bulwer-Lytton.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: office 0-11.2 ft; waiting room 11.2-29.2 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. heights scaled from the sheet; upstairs rooms not drawn; the pointed ornament in the gable and the cresting left off; town side and end windows are guesses.

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheets 14-15 (MPL MilwRoad 6186)
- Wikipedia, Lytton, Iowa (web)
- Public timetable station index (master list): 1910, 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Lytton_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Lytton.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Lytton_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
