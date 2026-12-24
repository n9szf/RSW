# Green Island, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the last batch with a 1940 population (86 stations); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Compared with photographs, 23 Dec 2026
Rev 3: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Green Island 1960 (three photos) (looked at on the web, not copied).
They show: gable depot with a two-storey signal tower in the middle of the track side, two windows in the end.
- Size about 30 x 24 + 28 x 24 ft; wood frame; gable roof, square two-storey signal tower.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Green_Island_Depot_rev2.scad.

## Rev 2, 23 December 2026
**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**
- Plan: none found; shape from the photograph.
- Estimates: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
- Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13301 (Iowa Heritage) https://www.iowaheritage.org/items/show/13301.
- The first version is kept as Notes / Green_Island_Depot_rev1.scad.

## Built
unknown (standing by 1915). Plan: none found; shape from the photograph.

## Still standing?
unknown

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Green Island was the junction north of Sabula where the line to Maquoketa left the river. About noon on 7 April 1915 fire broke out in several places on the depot roof. The water barrels were full, and agent Mike Burns saved the building.

A photograph in the University of Iowa's Vander Maas collection shows a gabled building with windows in the end, beside a water tank. The model was shaped from it, so its measurements are estimates.

It is in the station index of the 1953 public timetable.

Town: Green Island had 148 people in 1940.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- Milwaukee Road Magazine, May 1915
- Public timetable station index (master list): 1953
- University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13301 (Iowa Heritage) https://www.iowaheritage.org/items/show/13301

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Green_Island_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Green Island.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Green_Island_Depot.glb; viewer picture made on Shops (Processed, station_pictures_90_2026-12-22.py)
- Notes / Green_Island_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rev100_2026-12-23.py.
