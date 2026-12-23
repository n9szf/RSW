# Summit, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
about 1898-99 (plan dated November 1898, "as built at Summit"). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
probably no (not on the state list of surviving depots)

## The model
- Size 48 x 20 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The company's Album of Depot Plans has a sheet drawn in November 1898 and marked "as built at Summit". It is a 20 x 48 ft depot with a waiting room, a small office set into its corner behind a bay, and a freight room. The model follows that sheet.

It is in the station index of the 1943 and 1953 public timetables.

Town: Summit was laid out in 1892 and named for its high ground.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: freight 0-27.6 ft; office 27.6-36.8 ft; waiting room 36.8-48 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. heights scaled from the sheet; on the sheet the office takes a corner out of a 19 ft 8 in waiting room, drawn here side by side.

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheet 5 (MPL MilwRoad 6177)
- SD State Historic Preservation Office, South Dakota's Railroads, Appendix 3, extant depots https://history.sd.gov/preservation/docs/SDRailroad.pdf
- Wikipedia, Summit, South Dakota (web)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Summit_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Summit.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Summit_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
