# Avoca, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Avoca 1947 (two photos); also the company photograph used before (looked at on the web, not copied).
They show: gable depot with two small upstairs windows and a blank wall below them in one end, light over a dark foot.
- Size about 62 x 26 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Avoca_Depot_rev1.scad.

## Built
unknown (before 1919). Plan: none found; shape from the photograph.

## Still standing?
unknown

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
A government valuation photograph of 19 June 1919 shows the Avoca depot: a tall clapboard building with its gable to the road, boxed cornices, two attic windows and a square office bay. The platforms around it were part concrete and part plank.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: The village was named for Avoca in County Wicklow, Ireland.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- MPL MilwRoad 7448, valuation photograph and notes, 19 June 1919
- Wikipedia, Avoca, Wisconsin (web)
- Public timetable station index (master list): 1910, 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Avoca_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Avoca.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Avoca_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
