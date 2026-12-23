# Dante, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the last batch with a 1940 population (86 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
about 1902 or later (standard plan dated January 1902). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
probably no (not on the state list of surviving depots)

## The model
- Size 60 x 24 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Dante was on the Milwaukee's line west from Yankton through Charles Mix County. The company's Album of Depot Plans names it on the standard 24 x 60 ft plan of 1902, which the model follows.

It is in the station index of the 1943 and 1953 public timetables.

Town: Dante had 118 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: freight 0-16.5 ft; agent's rooms 16.5-29.5 ft; office 29.5-40 ft; waiting room 40-60 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. heights scaled from the sheet; the office shares its strip of the building with the agent's bedroom on the sheet, drawn here with straight partitions; ridge cresting and the fringe under the eaves left off.

## Sources
- Album of Depot Plans sheet 31, Jan 1902 (private reference)
- SD State Historic Preservation Office, South Dakota's Railroads, Appendix 3, extant depots https://history.sd.gov/preservation/docs/SDRailroad.pdf
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Dante_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Dante.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Dante_Depot.glb; viewer picture made on Shops (Processed, station_pictures_90_2026-12-22.py)
