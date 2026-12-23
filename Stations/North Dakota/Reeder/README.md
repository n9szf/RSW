# Reeder, ND - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the last batch with a 1940 population (86 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
about 1907 (standard plan dated 24 December 1906). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
unknown

## The model
- Size 63.5 x 24 ft; wood frame, two storeys; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Reeder grew up with the Milwaukee's line to the Pacific. The company's Album of Depot Plans names it on the standard Class A depot, drawn for Wakpala, South Dakota, on Christmas Eve 1906. The building has a waiting room at one end and a baggage room at the other. Between them are the office and three rooms where the agent lived. The model follows that drawing.

It is in the station index of the 1943 and 1953 public timetables.

Town: Reeder had 263 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: baggage 0-20 ft; agent's rooms 20-36 ft; office 36-45 ft; waiting room 45-63.5 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. heights scaled from the sheet; the baggage room is 20 ft as drawn, but the sheet marks its length as variable; the office shares its strip with a bedroom on the sheet, drawn here with straight partitions.

## Sources
- MPL MilwRoad 6235, Album of Depot Plans sheet 62, drawing A-8490, Dec 1906 (private reference)
- History of Pacific Coast Extension construction, company record (Milwaukee Road Archives; Research Library)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Reeder_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Reeder.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Reeder_Depot.glb; viewer picture made on Shops (Processed, station_pictures_90_2026-12-22.py)
