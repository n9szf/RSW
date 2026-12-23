# Orfordville, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: date and basics documented, sizes guessed.**

## Built
1886. Plan: none found.

## Still standing?
yes - National Register 1988; moved 60 ft west in 1914

## The model
- Size 60 x 24 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Fire destroyed the first Orfordville depot on 15 April 1886, and the railroad began this one two weeks later. It is one storey, of wood, with wide bracketed eaves and decorative trusses in the gables. The waiting room is at the west end, then the office with its bay, a small baggage room, and a freight room that takes up half the building. It was moved 60 feet in 1914 so that Center Street could be extended.

It is in the station index of the 1943 and 1953 public timetables.

Town: J. T. Dodge platted the town in 1855 when he learned the railroad would come through.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: freight 0-27 ft; baggage 27-33 ft; office 33-43 ft; waiting room 43-60 ft. ESTIMATE.

## ESTIMATE
length and width guessed; the order of the rooms, and the freight room taking half the building, are from the National Register text; gable trusses simplified. Size, wall height, roof shape, material, every opening, room layout and colours are guesses.

## Sources
- Wikipedia, Orfordville Depot, from the National Register nomination (web)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Orfordville_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Orfordville.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Orfordville_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
