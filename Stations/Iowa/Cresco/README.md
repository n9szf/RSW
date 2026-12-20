# Cresco, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it. Shape and rooms from the 1919 Album of Depot Plans sheet 83 (proposed passenger depot, Cresco, 18 Oct 1912): baggage room 32 ft (lower hip), then smoking room 23 ft, office and conductor's room 15 ft with a bay on the track side, general waiting room 34'6" with toilets off a passage, and an open pavilion at the east end; 110'6" overall plus the pavilion. Probably built to this plan (ICC photo 1918), not yet confirmed.

## Built
probably about 1912-13 to the 1912 plan (MPL 6255, 1919 album sheet 83) - not confirmed; a depot and a separate freight house were photographed by the ICC in 1918. Plan: 1919 Album of Depot Plans sheet 83, 'Proposed Passenger Depot, Cresco, Ia.', C.M.&St.P. engineering department, Chicago, 18 Oct 1912 (MPL 6255) - probably built to it (MPL 7320 ICC photo 1918). Modelled as built.

## Still standing?
no - Cresco is no longer on a railroad and the depot site (south of the tracks along 1st Ave, between Elm and 2nd St) is empty; date razed unknown

## What is known
- Size: unknown - modelled 72.5 x 24 ft ESTIMATE; storeys 1; roof hip; material frame.
- Colour: unknown (default gray used).
- Changes: Line through Cresco last run November 1983; rails pulled about mid-1984 (towns-and-nature blog, citing local railfans).
- Interior found: unknown - read room lengths off MPL 6255 floor plan (we hold sheet 83)
- MPL drawings are private (in copyright) - modelling only.

## History
Cresco was platted in 1866 as the railroad pushed across northeast Iowa, and it became a Milwaukee Road town. For more than a century the depot sat south of the tracks along 1st Avenue, between Elm and 2nd Streets. In 1912 the Milwaukee's Bridge and Building Department drew plans for a new passenger depot at Cresco. When valuation photographers came through in 1918 they photographed both a depot and a separate freight house, which fits a passenger-only station like the 1912 plan, so the plan was probably built. That still needs checking against the 1918 photo. The last train ran through Cresco in November 1983 and the rails came up in 1984. The depot is gone, but a restored Milwaukee Road FP7 diesel is on display in the town's Beadle Park.

Town: Norman Borlaug, the 'father of the Green Revolution' and winner of the 1970 Nobel Peace Prize, grew up near Cresco and went to Cresco High School. (Wikipedia, Cresco, Iowa https://en.wikipedia.org/wiki/Cresco,_IA)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (plan): waiting room 0-23 ft, agent / ticket office 23-38 ft, waiting room 38-72.5 ft.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
heights (not written on the sheet), pavilion length 26 ft (drawn but not dimensioned), window sizes, colours (default gray); the baggage room block is 32 x 22.5 ft from the sheet.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6255 Proposed Passenger Depot Cresco, IA. (1912) - company drawing
- MPL MilwRoad 7320 Cresco, Iowa Depot (1918 ICC valuation photo, ICC 16-734)
- MPL MilwRoad 7332 Cresco, Iowa Freight House (1918 ICC valuation photo)
- IAGenWeb Howard County, Railroad depots page https://www.iagenweb.org/howard/ThisNThat/RailroadDepots.html (web)
- Towns and Nature blog, 'Cresco IA - lost Milwaukee depot' https://towns-and-nature.blogspot.com/2024/10/cresco-ia-lostmilwaukee-depot-and-lost.html (web)
- Wikipedia, Cresco, Iowa (web)

## MPL items
- MPL MilwRoad 6255 Proposed Passenger Depot Cresco, IA. (1912 plan, elevations and floor plan; in copyright)
- MPL MilwRoad 7320 Cresco, Iowa Depot (1918 ICC photo; believed public domain)
- MPL MilwRoad 7332 Cresco, Iowa Freight House (1918 ICC photo; believed public domain)

## Photos (not downloaded - links only)
- Cresco depot, ICC valuation photo (1918; believed US public domain (MPL)): https://content.mpl.org/digital/bl/dmwebservices/index.php?q=dmGetItemInfo/MilwRoad/7320/json
- Cresco freight house, ICC valuation photo (1918; believed US public domain (MPL)): https://content.mpl.org/digital/bl/dmwebservices/index.php?q=dmGetItemInfo/MilwRoad/7332/json
- Cresco Depot (postcard/photo) (unknown; IAGenWeb, contributed; rights not stated): https://www.iagenweb.org/howard/photos/rr_photos/Cresco.jpg
- Cresco Depot (second view) (unknown; IAGenWeb, contributed; rights not stated): https://www.iagenweb.org/howard/photos/rr_photos/Cresco2.jpg
- Cresco station with Milwaukee train 601 (T. J. Post photo, via Facebook) (June 1976; private, all rights reserved): https://towns-and-nature.blogspot.com/2024/10/cresco-ia-lostmilwaukee-depot-and-lost.html

## Historical society
Howard County Historical Society (Howard County Historical Preservation & Educational Center), 220 7th St W, Cresco (https://www.howard-county.com/attraction/howard-county-museum). Contact: phone only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Cresco_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Cresco.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Cresco_Depot.glb, viewer picture Blender / Renders / Fleet / Cresco_Depot.png).

## Open question
Compare the 1918 ICC photo (MPL 7320) with the 1912 plan (MPL 6255 / sheet 83) to confirm the plan was built.
