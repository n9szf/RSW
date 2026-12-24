# Belmont, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Belmont 1949 (two photos) (looked at on the web, not copied).
They show: board-and-batten gable depot with deep bracketed eaves, freight door and attic window in one end, a pair of windows in the other.
- Size about 62 x 26 ft; wood frame, boards and battens; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Belmont_Depot_rev1.scad.

## Built
about 1868-69 (state inventory: 1868; first train October 1869). Plan: none found.

## Still standing?
yes when surveyed in 1984 - 102 Market St, vacant

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Belmont grew up in 1868 as a stop on the Platteville & Calamine, and its first train came in October 1869. A depot was built then. The state inventory lists a vacant board-and-batten depot with large braces at 102 Market Street, but is not certain that it is that first building. The Milwaukee took over the line in 1880.

It is in the station index of the 1943 public timetable.

Town: The first capitol of the Wisconsin Territory stood a few miles northwest of the village, in 1836.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Wisconsin Historical Society, property record 66324 https://www.wisconsinhistory.org/Records/Property/HI66324
- Wikipedia, Belmont, Wisconsin (web)
- Public timetable station index (master list): 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Belmont_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Belmont.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Belmont_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
