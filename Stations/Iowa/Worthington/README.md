# Worthington, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Worthington 1959 (looked at on the web, not copied).
They show: gable depot with a cross gable over the office, one window in the end, one chimney.
- Size about 56 x 24 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Worthington_Depot_rev1.scad.

## Built
unknown. Plan: none found; shape from the photograph.

## Still standing?
unknown

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
A photograph shows a long gabled depot at Worthington, with one window in the end wall.

It is in the station index of the 1943 and 1953 public timetables.

Town: Worthington is in Dubuque County, Iowa. It had 326 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13602 (Iowa Heritage) https://www.iowaheritage.org/items/show/13602
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Worthington_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Worthington.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Worthington_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
