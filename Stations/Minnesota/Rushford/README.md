# Rushford, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Rushford 1954 (looked at on the web, not copied).
They show: two-storey board-and-batten depot, nearly blank end wall with two boarded windows, dark band; the roof over the platform is not modelled.
- Size about 62 x 26 ft; wood frame, boards and battens, two-storey part; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Rushford_Depot_rev1.scad.

## Built
1867. Plan: none found.

## Still standing?
yes - museum and trail center on its original site, S. Elm St

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The two-storey depot at Rushford dates from 1867, when the Southern Minnesota Railroad came up the Root River valley. It still stands on its original site. The rails are gone, but the line is now the Root River trail, and the depot serves as a museum and visitor center.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: The first pioneers pole-boated up the Root River to the mouth of Rush Creek.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- west2k.com, Fillmore County stations (web)
- Wikipedia, Rushford, Minnesota (web)
- Public timetable station index (master list): 1910, 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Rushford_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Rushford.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Rushford_Depot.glb; pictures from aurora job stations75_1222
