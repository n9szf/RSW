# Jackson Junction, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-21 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Jackson Junction 1948 (looked at on the web, not copied).
They show: two-storey gable depot with a one-storey wing, one big chimney.
- Size about 34 x 26 + 32 x 24 ft; wood frame, two-storey part; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Jackson_Junction_Depot_rev1.scad.

## Built
unknown (junction made 1880 or 1883; the sources differ). Plan: none found. Modelled as built.

## Still standing?
unknown

## What is known
- Colour: unknown (Milwaukee default light gray #BDBDB6, trim #55585A).
- MPL drawings are private (in copyright) - modelling only.

## History
Jackson Junction in Winneshiek County is where the Milwaukee's Calmar-Cedar Rapids branch (completed 1880 per Calmar chronology; 1883 per the township history) left the Prairie du Chien-Mason City line west of Calmar. The township history says trains stopped at the junction to transfer passengers, which gave the place its name. No source found describing the depot building, its plan, size or fate.

Town: The 'Battle of Jackson Junction' in 1893: farmers building a warehouse fought a Milwaukee track crew with crowbars, hammers, clubs and rocks; eight men were severely injured, and the railroad probably prevailed. (Ossian history, iagenweb.org/winneshiek/History/Ossian/WebHTML/Page059.htm (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad search 'Jackson Junction': query with space returned an error (no results obtained)
- https://iagenweb.org/winneshiek/townships/jackson.htm (web)
- https://iagenweb.org/winneshiek/History/Calmar/Events in Calmar0001.htm (web)
- https://iagenweb.org/winneshiek/History/Ossian/WebHTML/Page059.htm (web)

## Photos (not downloaded - links only)
- none found

## Historical society
Winneshiek County Historical Society (https://www.winneshiekcountyhistoricalsociety.com/). Email published by the society: winneshiek.historical.society@gmail.com. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Jackson_Junction_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Jackson Junction.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1221 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Jackson_Junction_Depot.glb, viewer picture Blender / Renders / Fleet / Jackson_Junction_Depot.png).
