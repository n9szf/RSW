# Rathbun, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: from a company plan.**

## Built
unknown (town began 1892); standard plan dated 1891. Plan: see Sources; followed for size, rooms and roof.

## Still standing?
unknown

## The model
- Size 48 x 24 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Rathbun was a coal-mining town, set up in 1892 in a valley described as one continuous mining camp. The company's Album of Depot Plans lists it on the standard Class B plan of 1891, 24 x 48 ft, with a waiting room, a small office and a freight room. The model follows that plan.

It is in the station index of the 1943 and 1953 public timetables (marked non-agency: 1953).

Town: Rathbun was incorporated in 1897.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: freight 0-24 ft; office 24-33 ft; waiting room 33-48 ft. From the plan.

## ESTIMATE
wall and ridge heights, window spacing, colours. room widths read from a small copy of the sheet.

## Sources
- Milwaukee Road, Album of Depot Plans (1919), sheet 126
- Wikipedia, Rathbun, Iowa (web)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Rathbun_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Rathbun.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Rathbun_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
