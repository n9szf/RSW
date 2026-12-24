# Roselle, IL - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Roselle 1953 (looked at on the web, not copied).
They show: small depot with clipped gables, a pair of windows in the end, one chimney.
- Size about 42 x 20 ft; wood frame; clipped gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Roselle_Depot_rev1.scad.

## Built
1873, replaced 1971. Plan: none found.

## Still standing?
no - replaced in 1971 by a station four blocks east

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Roselle's first depot was built in 1873, when the Chicago & Pacific came through on its way to Elgin. It stood between Park and Prospect streets. A new commuter station four blocks away replaced it in 1971.

It is in the station index of the 1943 and 1953 public timetables.

Town: Roselle is said to be on the railroad because a Hough, president of the Chicago & Pacific, had the survey changed to run through it.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Wikipedia, Roselle, Illinois and Roselle station (web)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Roselle_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Roselle.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Roselle_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
