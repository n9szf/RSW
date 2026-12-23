# Rockwell City, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
1900 (plan dated 17 Jan 1900, J. U. Nettenstrom). Plan: see Sources; followed for size, rooms and roof.

## Still standing?
unknown

## The model
- Size 64 x 24 ft; wood frame; hip roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The Album of Depot Plans names Rockwell City first on a 24 x 64 ft standard depot drawn in January 1900, also built at Sac City and Storm Lake. It had a men's and a women's waiting room either side of the office, a baggage room, and a pointed turret above the bay.

It is in the station index of the 1943 public timetable.

Town: Rockwell City was platted in 1876 and named for its founders, John and Charlotte Rockwell.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: baggage 0-17 ft; women's waiting room 17-35 ft; office 35-47.5 ft; waiting room 47.5-64 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. the turret is drawn square with a pyramid roof; cresting left off. Sac City (19 Dec model) is the same plan and has no turret yet.

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheet 129
- Wikipedia, Rockwell City, Iowa (web)
- Annual report, year ending June 1899 (passenger station spending at Rockwell City)
- Public timetable station index (master list): 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Rockwell_City_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Rockwell City.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Rockwell_City_Depot.glb; pictures from aurora job stations75_1222
