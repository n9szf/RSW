# Spring Green, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
1892 (drawing 5274, J. T. W. Jennings). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
unknown

## The model
- Size 85 x 24 ft; wood frame; flared hip roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Architect J. T. W. Jennings drew one station plan in 1892 for both Eagle and Spring Green. It is a long building under a sweeping, steep hipped roof with two finials: freight room, office with a bay, a big waiting room and a baggage room, with diamond-paned sash. The model follows that sheet.

It is in the station index of the 1943 and 1953 public timetables.

Town: Frank Lloyd Wright's home, Taliesin, is just outside Spring Green.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: baggage -0-9.6 ft; waiting room 9.6-40 ft; office 40-51 ft; freight 51-85 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. drawn with plain sash (diamond panes on the sheet), without the ridge finials; the freight room door is a guess because the track elevation shows none.

## Sources
- MPL MilwRoad 7551 (drawing 5274), 1892
- Wikipedia, Spring Green, Wisconsin (web)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Spring_Green_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Spring Green.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Spring_Green_Depot.glb; pictures from aurora job stations75_1222
