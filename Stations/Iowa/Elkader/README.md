# Elkader, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Elkader 1960 (two photos) (looked at on the web, not copied).
They show: gable frame depot, two large windows in one end, freight door in the other.
- Size about 58 x 24 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Elkader_Depot_rev1.scad.

## Built
1875 (Iowa Eastern, narrow gauge). Plan: none found.

## Still standing?
no - torn down in 1974; a copy built from the plans opened as a museum on 1 June 2024

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The narrow-gauge Iowa Eastern reached Elkader in 1875 and built this depot. The Milwaukee Road bought the line, and its first train came in September 1889. The depot was torn down in 1974. Larry Lerch and other volunteers built a new one, 24 by 60 feet, from the original plans. It opened as a museum in 2024.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: Elkader is in Clayton County, Iowa. It had 1,556 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- The Gazette, 9 September 2018, https://www.thegazette.com/?p=78774
- University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 12907 (Iowa Heritage) https://www.iowaheritage.org/items/show/12907
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1910, 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Elkader_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Elkader.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Elkader_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
