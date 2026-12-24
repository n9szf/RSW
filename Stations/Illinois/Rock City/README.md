# Rock City, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Rock City 1950 (looked at on the web, not copied).
They show: small hip-roofed depot, light walls over a dark band, one chimney.
- Size about 40 x 20 ft; wood frame; hip roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Rock_City_Depot_rev1.scad.

## Built
unknown. Plan: none found for this town; now drawn from photographs.

## Still standing?
listed among surviving depots; not checked

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
A list of Milwaukee Road depots includes Rock City among those still standing.

It is in the station index of the 1943 and 1953 public timetables.

Town: Rock City is in Stephenson County, Illinois. It had 134 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Wikipedia, list of Milwaukee Road depots https://en.wikipedia.org/wiki/Milwaukee_Road_Depot
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Rock_City_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Rock City.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Rock_City_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
