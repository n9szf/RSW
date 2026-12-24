# Gratiot, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Gratiot 1948 and 1953 (four photos) (looked at on the web, not copied).
They show: hip-roofed frame depot with wide eaves, light over a dark band, one chimney, platform at the freight end.
- Size about 56 x 26 ft; wood frame; hip roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Gratiot_Depot_rev1.scad.

## Built
1895, added to in 1916 (Wisconsin Historical Society). Plan: none found.

## Still standing?
yes - 5930 Main Street; new siding, roof line and windows by 2011

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The Gratiot depot was built in 1895 and added to in 1916. The village owned it for years, and a local committee formed to save it. By 2011 it had new siding and a changed roof.

It is in the station index of the 1910 and 1943 and 1953 public timetables.

Town: Gratiot is in Lafayette County, Wisconsin. It had 297 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Wisconsin Historical Society property record 74511 https://www.wisconsinhistory.org/Records/Property/HI74511
- Monroe Times, Gratiot depot committee https://themonroetimes.com/local-news/committee-formed-donations-sought-for-gratiot-depot
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1910, 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Gratiot_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Gratiot.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Gratiot_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
