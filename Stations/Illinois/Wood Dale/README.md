# Wood Dale, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Wood Dale 1946 (looked at on the web, not copied).
They show: small gable depot with bracketed eaves, one shuttered window in the end.
- Size about 42 x 20 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Wood_Dale_Depot_rev1.scad.

## Built
1930, rebuilt 1946. Plan: none found.

## Still standing?
no - Metra station on the line today

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Wood Dale was a suburban stop on the Milwaukee's line west from Chicago to Elgin. A station opened here in 1930 and was rebuilt sixteen years later. The timetables of 1943 and 1953 list the stop without an agent, so the model is a small passenger building. Metra trains still stop here.

It is in the station index of the 1910 and 1943 and 1953 public timetables (marked non-agency: 1943 1953).

Town: The place was first called Lester's Station, after the early settler John Lester.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Wikipedia, Wood Dale, Illinois and Wood Dale station (web)
- Public timetable station index (master list): 1910, 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Wood_Dale_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Wood Dale.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Wood_Dale_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
