# Caledonia, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Caledonia 1954 (two photos) (looked at on the web, not copied).
They show: long low hip-roofed depot with bracketed eaves, two tall chimneys, freight door in the end.
- Size about 68 x 26 ft; wood frame; hip roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Caledonia_Depot_rev1.scad.

## Built
unknown. Plan: none found for this town; now drawn from photographs.

## Still standing?
no - moved by a local resident, then torn down in the late 1970s or early 1980s

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The Caledonia depot stood on North Ramsey Street. A local man bought it and moved it to his land, but in the late 1970s or early 1980s the village had it torn down.

It is in the station index of the 1910 and 1943 public timetables.

Town: Caledonia is in Houston County, Minnesota. It had 1,985 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- west2k.com, Minnesota Railroad Stations Past & Present https://www.west2k.com/mnstations/houston.shtml
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1910, 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Caledonia_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Caledonia.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Caledonia_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
