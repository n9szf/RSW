# Belmont, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: date and basics documented, sizes guessed.**

## Built
about 1868-69 (state inventory: 1868; first train October 1869). Plan: none found.

## Still standing?
yes when surveyed in 1984 - 102 Market St, vacant

## The model
- Size 52 x 24 ft; wood frame; gable roof.
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Belmont grew up in 1868 as a stop on the Platteville & Calamine, and its first train came in October 1869. A depot was built then. The state inventory lists a vacant board-and-batten depot with large braces at 102 Market Street, but is not certain that it is that first building. The Milwaukee took over the line in 1880.

It is in the station index of the 1943 public timetable.

Town: The first capitol of the Wisconsin Territory stood a few miles northwest of the village, in 1836.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Main block, x from its right-hand end as seen from the track: waiting room 0-16.64 ft; office 16.64-27.64 ft; freight 27.64-52 ft. ESTIMATE.

## ESTIMATE
Size, wall height, roof shape, every opening, room layout and colours are guesses.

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
