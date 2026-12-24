# Lyle, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Lyle 1960 (looked at on the web, not copied).
They show: wide one-storey gable depot, dark, a door between two windows in the end, one large chimney.
- Size about 54 x 28 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Lyle_Depot_rev1.scad.

## Built
unknown. Plan: none found for this town; now drawn from photographs.

## Still standing?
no - torn down in 1965

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The Lyle depot stood on the north side of Elm Street until 1965.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: Lyle is in Mower County, Minnesota. It had 513 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- west2k.com, Minnesota Railroad Stations Past & Present https://www.west2k.com/mnstations/mower.shtml
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1910, 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Lyle_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Lyle.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Lyle_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
