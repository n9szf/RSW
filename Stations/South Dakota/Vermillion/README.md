# Vermillion, SD - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from a company plan.** The first version was a guess, 72 x 24 ft.
- Plan: album sheet 122, drawing B-3090, built in 1926 (MPL MilwRoad 6293).
- Size: 155 x 26 ft, plus a 22 ft open porch. Walls: stucco over brick. Roof: hip between raised corner piers; nearly flat over the freight end.
- Estimates: the brick base is drawn in stucco; tile coping left off; the express office and toilets not drawn; colours.
- Source: MPL MilwRoad 6293, album sheet 122, drawing B-3090, built in 1926 (company drawing, private reference).
- The first version is kept as Notes / Vermillion_Depot_rev1.scad.

## Built
1926 (the company sheet says "Built in 1926"); it followed a frame depot of 1914 (album sheet 46, MPL 6218). Plan: album sheet 122, drawing B-3090, built in 1926 (MPL MilwRoad 6293).

## Still standing?
yes - SD SHPO extant-depot list: CM&StP depot, not moved, still used by the railroad (exact address not found)

## What is known
- Size and shape: see Rev 2 above.
- Colour: unknown (default gray).
- Changes: the 1926 sheet is a new, larger stucco station, not an alteration of the 1914 one.
- Interior found: rooms on the company plan
- MPL drawings are private (in copyright) - modelling only.

## History
The Dakota Southern laid rails from Sioux City to Vermillion in 1872 and on to Yankton by early 1873. The Milwaukee Road took over the line in 1881. That spring the Great Flood washed away most of the old river-bottom town, and residents rebuilt on the bluff. The Milwaukee drew a frame passenger station for Vermillion in 1914 and a larger stucco one, built in 1926, which is the one modelled. The University of South Dakota opened in 1882, and students arrived by Milwaukee trains for decades. The state historic preservation office lists the Vermillion depot as still standing on its original site and still in railroad use.

The company's drawing of the depot (album sheet 122, drawing B-3090, built in 1926) gives its size, rooms and openings, and the model follows it.

Town: Vermillion was founded in 1859. After the 1881 flood the town moved to the top of the bluff, and the University of South Dakota opened there in 1882. (Wikipedia - Vermillion, South Dakota (web))

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.

## ESTIMATE
the brick base is drawn in stucco; tile coping left off; the express office and toilets not drawn; colours.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 6218 'Passenger Station Vermillion, So. Dak.' (1914), MRAC 20
- MPL MilwRoad 6293 'Passenger Station Vermillion So. Dak.' (1926; 1924 also in record), MRAC 20
- MPL MilwRoad 6727 'Vermillion River Bridge'
- SD SHPO 'South Dakota's Railroads' (SDRailroad.pdf) App. 2-3 (web)
- The Reading Room @ USD, 'The railroad reached Vermillion 150 years ago', D. Peterson 2023 (web)
- Wikipedia - Vermillion, South Dakota (web)
- MPL MilwRoad 6293, album sheet 122, drawing B-3090, built in 1926 (company drawing, private reference)

## Photos (not downloaded - links only)
- Students arriving by train; men at the Vermillion station (USD Photograph Collection / Digital Library of SD) (early 1900s (undated); USD Archives - ask): https://readingroom.usd.edu/post/the-railroad-reached-vermillion-150-years-ago

## Historical society
Clay County Historic Preservation Commission (https://cchpc.org/). Status: none found.

## Files
- OpenSCAD / Vermillion_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (default).
- Notes / Book page - Vermillion.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Vermillion_Depot.glb, viewer picture Blender / Renders / Fleet / Vermillion_Depot.png).
- Notes / Vermillion_Depot_rev1.scad: the first version. New viewer picture: Processed, station_pictures_rev100_2026-12-23.py.

## Open question
A photograph to check the model against.
