# Waupun, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

**Evidence: photographs (shape, roof, doors, windows, chimneys where they show); sizes by eye.**

## Compared with photographs, 23 Dec 2026
Rev 2: redrawn. Photographs: Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Waupun 1946 (looked at on the web, not copied).
They show: gable depot with deep bracketed eaves, the front part a little higher and wider, boards and battens in the gable, one chimney.
- Size about 32 x 28 + 46 x 24 ft; wood frame, boards and battens; gable roof.
- Colour: default light gray and dark gray; no colour photograph of its working years.
- Where older notes below differ, this section is right. The model before this one: Notes / Waupun_Depot_rev1.scad.

## Built
unknown - the Milwaukee & Horicon reached Waupun in 1856; the depot in WWI-era postcards is undated. Plan: none found. Modelled as built.

## Still standing?
unknown - moved to private property on WI 103; present state not confirmed

## What is known
- Colour: unknown (default gray used).
- Changes: At some date the depot was moved from Franklin St. to D. T. Kedinger's property on State Highway 103, and he took off its additions (Waupun Historical Society photos)
- Interior found: unknown
- MPL drawings are private (in copyright) - modelling only.

## History
The Milwaukee & Horicon Railroad reached Waupun in 1856 and was sold to the Milwaukee & St. Paul in 1863, so the town was on the Milwaukee Road for well over a century. In 1980 the line went to the state and is now run by the Wisconsin & Southern. The Milwaukee depot (the 'St. Paul depot') stood on the east side of the Jackson Street crossing. A postcard in the Waupun Historical Society collection shows a crowd there seeing local soldiers off to the First World War. Later the depot was moved off its site on Franklin Street to a private property on State Highway 103, where the owner removed its additions. Whether it still stands there is not known.

Town: Waupun's name was meant to be 'Waubun', an Ojibwe word for dawn or the east, but a state spelling error made it Waupun. The town has been home to the Wisconsin State Penitentiary since 1851. (Wikipedia, Waupun, Wisconsin - https://en.wikipedia.org/wiki/Waupun,_Wisconsin)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms follow from the doors and the bay: ESTIMATE.

## ESTIMATE
Every size (scaled by eye against doors and windows), the town side, whatever the photographs hide, the rooms, and the colours unless a colour photograph is named.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad search: no Waupun depot drawing (only a 1985 personnel page)
- Waupun Historical Society, Postcard, Railroad Depot, St Paul Depot (web) - https://hub.catalogit.app/waupun-historical-society/folder/entry/bfa19500-6072-11ee-bb05-439ff42a7cb7
- Waupun Historical Society, Postcard, Railroad Depot, WWI (web) - https://hub.catalogit.app/waupun-historical-society/folder/entry/postcard-railroad-depot-wwi
- Waupun Historical Society, Photograph, Moving the Waupun Train Depot (web) - https://hub.catalogit.app/waupun-historical-society/folder/entry/moving-the-waupun-train-depot.
- Wikipedia, Waupun, Wisconsin (web) - https://en.wikipedia.org/wiki/Waupun,_Wisconsin

## MPL items
- none found

## Photos (not downloaded - links only)
- Postcard, St. Paul depot at Jackson St. crossing (undated; Waupun Historical Society): https://hub.catalogit.app/waupun-historical-society/folder/entry/bfa19500-6072-11ee-bb05-439ff42a7cb7
- Postcard, crowd at depot sending soldiers to WWI (about 1917-18; Waupun Historical Society): https://hub.catalogit.app/waupun-historical-society/folder/entry/postcard-railroad-depot-wwi
- Three photos of the depot being moved to WI 103 (undated; Waupun Historical Society): https://hub.catalogit.app/waupun-historical-society/folder/entry/moving-the-waupun-train-depot.

## Historical society
Waupun Historical Society (Heritage Museum, 22 S Madison St) (https://hub.catalogit.app/waupun-historical-society). Contact: phone only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Waupun_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Waupun.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Waupun_Depot.glb, viewer picture Blender / Renders / Fleet / Waupun_Depot.png).

## Open question
The build date and size, and whether the moved depot still survives on WI 103
