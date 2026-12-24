# Winneconne, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-22 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Research Library (R:) was not reachable tonight, so no album sheet, annual report or magazine text was checked.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Winneconne 1948 (three photos) (looked at on the web, not copied).
They show: tall board-and-batten depot with a round vent in the gable and two chimneys, light paint.
- Size about 46 x 26 ft; wood frame, boards and battens; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Winneconne_Depot_rev1.scad.

## Built
1871 (the first depot of 1868 burned). Plan: none found; layout from the Wisconsin Historical Society survey (waiting room in the east half, office and baggage room in the west half). Modelled: as preserved (the survey describes the building as it is today).

## Still standing?
yes - moved in 1968 to 30 S. 6th Street, Winneconne; Winneconne Historical Society museum

## What is known
- Colour: unknown (Milwaukee default light gray #BDBDB6, trim #55585A); roof standing-seam metal (survey).
- MPL drawings are private (in copyright) - modelling only.

## History
The Chicago, Milwaukee & St. Paul reached Winneconne in 1868. The first depot burned and the present one was built in 1871: a one-story clapboard building with a standing-seam metal roof, wide eaves with exposed rafters, and six-over-six windows. The waiting room filled the east half and the office and baggage room the west half. After the line was abandoned the Winneconne Historical Society bought the depot in 1968 and moved it to 30 S. 6th Street, where it is part of the society's museum. It was surveyed in 1974 and 2013 and is rated contributing; the survey notes the floor plan has high integrity.

Town: The Winneconne Historical Society's museum is made up of five separate historic buildings on West Main Street, the depot among them. (Winneconne Historical Society (https://winneconnehistory.org/) (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
Company documents first, then government records, then web (marked).
- Wisconsin Historical Society, Architecture and History Inventory HI70890 (https://www.wisconsinhistory.org/Records/Property/HI70890) (government)
- https://winneconnehistory.org/ (web)
- MPL MilwRoad 8329, Locomotive #75 with railroad employees (may show the depot) - not yet examined

## Photos (not downloaded - links only)
- https://www.wisconsinhistory.org/Records/Property/HI70890 - survey photos
- https://thn794.rrpicturearchives.net/showPicture.aspx?id=4247719 (rights not stated)

## Historical society
Winneconne Historical Society - emailed 2026-12-22 (address published on https://winneconnehistory.org/contact-info/). Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Winneconne_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Winneconne.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1222 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Winneconne_Depot.glb, viewer picture Blender / Renders / Fleet / Winneconne_Depot.png).
