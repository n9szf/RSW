# Orfordville, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Orfordville 1961 (five photos) (looked at on the web, not copied).
They show: steep gable depot with stick ornament, a cross gable over the office on the track side, deep bracketed eaves.
- Size about 52 x 24 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Orfordville_Depot_rev1.scad.

## Built
1886. Plan: none found.

## Still standing?
yes - National Register 1988; moved 60 ft west in 1914

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Fire destroyed the first Orfordville depot on 15 April 1886, and the railroad began this one two weeks later. It is one storey, of wood, with wide bracketed eaves and decorative trusses in the gables. The waiting room is at the west end, then the office with its bay, a small baggage room, and a freight room that takes up half the building. It was moved 60 feet in 1914 so that Center Street could be extended.

It is in the station index of the 1943 and 1953 public timetables.

Town: J. T. Dodge platted the town in 1855 when he learned the railroad would come through.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Wikipedia, Orfordville Depot, from the National Register nomination (web)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Orfordville_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Orfordville.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Orfordville_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
