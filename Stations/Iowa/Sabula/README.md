# Sabula, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 in the batch of 75 stations; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Compared with photographs, 23 Dec 2026
Rev 3: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Sabula 1947 (three photos) (looked at on the web, not copied).
They show: gable depot with a cross gable over the office, seen as one storey from the track; it stands on a bank and has a lower storey on the town side, which is not modelled.
- Size about 60 x 24 ft; wood frame; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Sabula_Depot_rev2.scad.

## Rev 2, 23 December 2026
**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**
- Plan: none found; shape from the photograph.
- Estimates: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
- Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13310 (Iowa Heritage) https://www.iowaheritage.org/items/show/13310.
- The first version is kept as Notes / Sabula_Depot_rev1.scad.

## Built
unknown. Plan: none found; shape from the photograph.

## Still standing?
unknown

## The model
- Colour: no evidence; Milwaukee default light gray #BDBDB6, trim #55585A.
- MPL drawings are private (in copyright) - modelling only.

## History
Sabula is where the Milwaukee's Chicago to Omaha main line reached Iowa, by the swing bridge over the Mississippi from Savanna. The railroad's bridge is still in use, now under Canadian Pacific. The Midwest Hiawatha was photographed passing through the town about 1950.

A photograph in the University of Iowa's Vander Maas collection shows a two-storey gabled building standing below the track bank, with stairs up to the track. The model was shaped from it, so its measurements are estimates.

It is in the station index of the 1910 public timetable.

Town: Sabula became Iowa's only island city when a new lock and dam flooded the lowlands behind it in 1939.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
- MPL MilwRoad 6976, Midwest Hiawatha at Sabula about 1950 (item title, photo to see)
- Wikipedia, Sabula Rail Bridge and Sabula, Iowa (web)
- Public timetable station index (master list): 1910
- University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13310 (Iowa Heritage) https://www.iowaheritage.org/items/show/13310

## Historical society
Not looked up in this batch.

## Files
- OpenSCAD / Sabula_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Sabula.md, Notes / Story.json (viewer)
- Blender / GLB / stations / Sabula_Depot.glb; pictures from aurora job stations75_1222
- Notes / Sabula_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rev100_2026-12-23.py.
