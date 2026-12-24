# Lansing, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (second run of the day); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Lansing 1954 (two photos) (looked at on the web, not copied).
They show: two-storey board-and-batten depot with bracketed eaves and two chimneys, one-storey freight wing on a platform.
- Size about 44 x 28 + 32 x 24 ft; wood frame, boards and battens, two-storey part; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Lansing_Depot_rev1.scad.

## Built
unknown (river line built about 1872). Modelled as built.

## Still standing?
unknown

## What is known
CM&StP depot photo in the Timothy Adams Iowa depot collection. Line: Milwaukee Road river line Dubuque - La Crosse (ex Chicago, Clinton, Dubuque & Minnesota).

## History
The Chicago, Clinton, Dubuque & Minnesota built its river line along the west bank of the Mississippi through Lansing in the early 1870s, and the line joined the Milwaukee system about 1880. Passenger trains between La Crosse and Dubuque stopped at Lansing until 8 June 1951. A photo of the Milwaukee depot at Lansing is in an Iowa depot collection, but we have not yet found its date of building or its plan, so the model is a best guess of a frame river-line depot with waiting room, office and freight room.

Town: Lansing was named after Lansing, Michigan, home of its first settler; its 1931 Black Hawk Bridge was taken down in December 2025. (Wikipedia - Lansing, Iowa (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## Sources
Company documents first, then government records, then web (marked).
- MPL Milwaukee Road collection search 'Lansing' (21 hits; only depot item 7429 is Lansing, Minnesota - not this town)
- IAGenWeb Allamakee, Adams depot album (web) - https://iagenweb.org/allamakee/album/Adams/Depots.htm
- Wikipedia, Lansing, Iowa (web)
- Waukon Standard, Waukon Junction paper (web)
- MPL items found: 7429 - Lansing, Minnesota Depot (different town, not Lansing IA)

## Historical society
Allamakee County Historical Society (Waukon) - form only

## Files
- OpenSCAD / Lansing_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - Lansing.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1216b (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Lansing_Depot.glb, viewer picture Blender / Renders / Fleet / Lansing_Depot.png).

## Estimates in the model
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Open question
Build date, size and fate of the Lansing IA depot (look at the Adams photo and Sanborn maps).
