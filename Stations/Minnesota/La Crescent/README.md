# La Crescent, MN - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: La Crescent 1954 (looked at on the web, not copied).
They show: very small hip-roofed station with windows all round, dark band, one chimney.
- Size about 22 x 16 ft; wood frame; hip roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / La_Crescent_Depot_rev1.scad.

## Built
1939 (the later, smaller station). Plan: none found for this town; now drawn from photographs.

## Still standing?
yes - moved to a bluff north of town, at a radio tower

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
La Crescent's first station was near Sycamore and North First Streets. In 1939 a smaller one took its place. That one still exists, on a bluff above the river north of town. The model is of the 1939 station.

It is in the station index of the 1953 public timetable.

Town: La Crescent is in Houston County, Minnesota. It had 815 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- west2k.com, Minnesota Railroad Stations Past & Present https://www.west2k.com/mnstations/houston.shtml
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / La_Crescent_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - La Crescent.md, Notes / Story.json (viewer)
- Blender / GLB / stations / La_Crescent_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
