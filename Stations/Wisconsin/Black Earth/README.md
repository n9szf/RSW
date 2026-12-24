# Black Earth, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the second batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Black Earth 1957 and 1963 (three photos) (looked at on the web, not copied).
They show: gable frame depot with bracketed eaves, door and window in the passenger end, large freight door in the other.
- Size about 52 x 24 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Black_Earth_Depot_rev1.scad.

## Built
1874. Plan: none found.

## Still standing?
yes when surveyed in 1979 - Mill St, museum and meeting place

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Black Earth's depot was built in 1874 on the old main line west of Madison. The state inventory describes it as Italianate, with clapboard walls and brackets under the eaves. It has been used as a museum and meeting place.

It is in the station index of the 1953 public timetable.

Town: The town was called Farmersville for a time and went back to Black Earth in 1857.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Wisconsin Historical Society, property record 5259 https://www.wisconsinhistory.org/Records/Property/HI5259
- Wikipedia, Black Earth, Wisconsin (web)
- Public timetable station index (master list): 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Black_Earth_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Black Earth.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Black_Earth_Depot.glb; viewer picture made on Shops (Processed, station_pictures_b_2026-12-22.py)
