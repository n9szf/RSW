# Center Junction, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Center Junction 1947 (two photos) (looked at on the web, not copied).
They show: board-and-batten gable depot with deep bracketed eaves, two windows in one end and a freight door in the other.
- Size about 50 x 24 ft; wood frame, boards and battens; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Center_Junction_Depot_rev1.scad.

## Built
unknown (standing in 1920). Plan: none found; shape from the photograph.

## Still standing?
unknown

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Two railroads crossed at Center Junction. A photograph taken for the government valuation in June 1920 shows a depot of upright boards, with two tall windows in the waiting-room end.

It is in the station index of the 1943 public timetable.

In the master list this stop is "Center Jet".

Town: Center Junction is in Jones County, Iowa. It had 204 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- MPL MilwRoad 7304, ICC valuation photograph, 27 June 1920
- University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13413 (Iowa Heritage) https://www.iowaheritage.org/items/show/13413
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Center_Junction_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Center Junction.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Center_Junction_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
