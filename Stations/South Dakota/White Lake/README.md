# White Lake, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): White Lake (used as a barn) (looked at on the web, not copied).
They show: two-storey gable block with a one-storey wing in front whose roof is slightly clipped.
- Size about 34 x 24 + 26 x 28 ft; wood frame, two-storey part; clipped gable and gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / White_Lake_Depot_rev1.scad.

## Built
unknown. Plan: none found for this town; now drawn from photographs.

## Still standing?
yes when the state list was made - moved, a barn

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The White Lake depot was moved and became a barn.

It is in the station index of the 1943 and 1953 public timetables.

Town: White Lake is in Aurora County, South Dakota. It had 496 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- SD State Historic Preservation Office, South Dakota's Railroads, Appendix 3, extant depots https://history.sd.gov/preservation/docs/SDRailroad.pdf
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1943, 1953

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / White_Lake_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - White Lake.md, Notes / Story.json (viewer)
- Blender / GLB / stations / White_Lake_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
