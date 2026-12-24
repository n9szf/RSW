# Bartlett, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Bartlett 1962 (two photos) (looked at on the web, not copied).
They show: gable depot with deep bracketed eaves, two small windows in one end, freight door in the other.
- Size about 50 x 20 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Bartlett_Depot_rev1.scad.

## Built
1873. Plan: none found.

## Still standing?
yes - Bartlett Depot Museum

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Bartlett's depot was built in 1873, on land and with money given by Luther Bartlett. It served trains on the line from Chicago to Elgin for more than 130 years. Metra opened a new station in December 2007, and the old depot became a museum.

It is in the station index of the 1910 and 1943 public timetables.

Town: The town was named for Luther Bartlett, who gave half of his woodlot for the depot.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Wikipedia, Bartlett, Illinois and Bartlett station (web)
- Public timetable station index (master list): 1910, 1943

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Bartlett_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Bartlett.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Bartlett_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
