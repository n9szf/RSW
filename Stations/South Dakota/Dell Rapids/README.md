# Dell Rapids, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
unknown (album sheet, drawing B-360; no date on the index). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
probably no (not on the state list of surviving depots)

## The model
- Size 78 x 24 ft; wood frame; hip roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The railroad reached Dell Rapids from Egan in 1881. The Album of Depot Plans has a later passenger depot for the town, 78 ft long, with a baggage room, a smoking room, the office with a passage behind it, and a large general waiting room. The model follows that sheet.

It is in the station index of the 1943 and 1953 public timetables.

Town: The town takes its name from the Dells of the Wisconsin River, and is known for its pink Sioux quartzite.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: waiting room 0-30.7 ft; office 30.7-46.5 ft; waiting room 46.5-62.5 ft; baggage 62.5-78 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. the sheet raises the middle of the roof above the ends; drawn here as one hipped roof.

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheet 50
- SD State Historic Preservation Office, South Dakota's Railroads, Appendices 2 and 3 https://history.sd.gov/preservation/docs/SDRailroad.pdf
- Wikipedia, Dell Rapids, South Dakota (web)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Dell_Rapids_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Dell Rapids.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Dell_Rapids_Depot.glb; pictures from aurora job stations75_1222
