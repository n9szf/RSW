# McGregor, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-17 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: McGregor 1948 (two of the four photos; another shows a brick building in the town with the railroad's emblem) (looked at on the web, not copied).
They show: two-storey gable depot by the river with a one-storey freight wing, freight door and name board in the end.
- Size about 36 x 26 + 34 x 26 ft; wood frame, two-storey part; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / McGregor_Depot_rev1.scad.

## Built
unknown (a depot burned 1913 or 1915; a 'New Depot' followed). Plan: unknown. Modelled as built.

## Still standing?
unknown

## What is known
- Depot fire 1913 or 1915; replacement depot built afterward [Clayton County IAGenWeb (web)]

## History
The Clayton County IAGenWeb depot album shows a McGregor depot photograph captioned as a fire in 1913, and a separate 'New Depot, McGregor' note says it possibly replaced a building that burned in 1915, so the fire year is uncertain. MPL has an item titled 'McGregor, Iowa Depot' (pointer 7306, no date given). Size, plan and the fate of the newer depot were not found.

Town: McGregor sits on the Mississippi opposite Prairie du Chien and was a major wheat shipping port in the 1850s-60s. (Wikipedia McGregor, Iowa (web), from search listing, not read in detail)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## Sources
Company documents first, then government records, then web (marked).
- MPL 7306 McGregor, Iowa Depot (title only)
- https://ns2.iagenweb.org/clayton/album/Adams/Depots_pg2.htm (web)
- MPL item: 7306 - McGregor, Iowa Depot, undated

## Photos (not downloaded - links only)
- https://ns2.iagenweb.org/clayton/album/Adams/Depots_pg2.htm (c.1913-15; Clayton County IAGenWeb album)

## Historical society
McGregor-Marquette Historical Society? (unverified) - none found

## Files
- OpenSCAD / McGregor_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default gray).
- Notes / Book page - McGregor.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1217 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / McGregor_Depot.glb, viewer picture Blender / Renders / Fleet / McGregor_Depot.png).

## Open question
Which fire year, and size/location of the replacement depot; view MPL 7306.
