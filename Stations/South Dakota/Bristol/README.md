# Bristol, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-23 with the towns that have a 1940 census figure (253 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Bristol (disused) (looked at on the web, not copied).
They show: long depot with clipped gables, door and window in the end, bracketed eaves.
- Size about 68 x 26 ft; wood frame; clipped gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Bristol_Depot_rev1.scad.

## Built
unknown. Plan: none found for this town; now drawn from photographs.

## Still standing?
yes when the state list was made - moved to Webster, museum

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
The Bristol depot was moved to the museum at Webster.

It is in the station index of the 1910 public timetable.

Town: Bristol is in Day County, South Dakota. It had 675 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- SD State Historic Preservation Office, South Dakota's Railroads, Appendix 3, extant depots https://history.sd.gov/preservation/docs/SDRailroad.pdf
- 1940 Census of Population, Vol. I, Table 5 (population)
- Public timetable station index (master list): 1910

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Bristol_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Bristol.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Bristol_Depot.glb; viewer picture made on Shops (Processed, station_pictures_253_2026-12-23.py)
