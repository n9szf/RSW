# Mabel, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Mabel 1954 (looked at on the web, not copied).
They show: long hip-roofed depot with wide eaves, two chimneys, dark lower walls.
- Size about 62 x 26 ft; wood frame; hip roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Mabel_Depot_rev1.scad.

## Built
unknown. Plan: none found for this town; now drawn from photographs.

## Still standing?
no - torn down in 2008

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The depot stood at the south end of Main Street and lasted until 2008.

It is in the station index of the 1943 and 1953 public timetables.

Town: Mabel is in Fillmore County, Minnesota. It had 741 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- west2k.com, Minnesota Railroad Stations Past & Present https://www.west2k.com/mnstations/fillmore.shtml
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Mabel_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Mabel.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Mabel_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
