# Marinette, WI - Milwaukee Road depot

**Evidence: National Register sizes and photographs of 1919 to 2024; heights by eye.**

**HAND-BUILT** on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Redrawn 23 Dec 2026
Rev 2: redrawn.
- Sizes from the National Register nomination (04001485): 24 x 112 ft with a 24 x 24 ft porte-cochere, rooms 23.6, 15 and 23.6 ft. The 112 ft does include the porte-cochere: the 1919 valuation sheet has a platform 88 ft long, which is the closed part, and 88 + 24 = 112.
- Photographs (looked at on the web, not copied): valuation photograph of 11 Oct 1919 (MPL MilwRoad 7490), Ritzman 1948, Rick Morgan (rrpicturearchives.net), Josh Lipnik 2024.
- They show: a high steep roof over the waiting rooms and office with lower gabled ends, a cross gable on both sides over the office, a three-sided bay on the track side and a square bay with four small windows on the street side, windows in threes, three chimneys, and groups of three tapered columns on clapboard piers.
- ESTIMATE: every height and roof slope, wing width 22 ft, exact places of openings. The diamond panes in the upper sash are not modelled.
- Colour: as restored (brown-gray over straw yellow); the first colours are not known.
- Where older notes below differ, this section is right. The model before this one: Notes / Marinette_Depot_rev1.scad. Uses _common / depot_gables.scad (new).

## Built
1903 (plans April 1903, opened September 1903; NRHP). Plan: J. U. Nettenstrom, CM&StP bridge and building department, Chicago. Modelled as built.

## Still standing?
yes - 650 Hattie Street, Marinette (moved 2004); offices planned

## What is known
- Size: 112 x 24 ft (National Register); one storey; frame.
- Colour: unknown (default gray used).
- Changes: Flared gable roof with taller cross-gabled centre and lower wings; 24x24 ft gabled porte-cochere on the north end on three tapered columns. Men's room later storage; garage door cut in east side. Moved about 400 ft south in 2004; NRHP 2005.
- Interior found: Tongue-and-groove walls, ceilings and cabinets with crown moulding; maple floors; wood dado and flared door mouldings; brass knobs and plates; ticket counter about three-quarters the width of the office; three brick chimneys (one left).
- MPL drawings are private (in copyright) - modelling only.

## History
The Milwaukee & Northern reached Marinette in 1883 with a branch from Crivitz, and the first passenger train arrived in January 1884. The line became part of the Milwaukee Road, which replaced the first depot in 1903. The new depot was drawn by J. U. Nettenstrom of the railroad's Chicago bridge and building office and opened in September 1903. It is a long frame building with a flared gable roof, a raised centre over the agent's office, and an open porte-cochere at the north end. Inside were a women's waiting room, the agent's office with a track-side bay, a men's waiting room and a baggage room. Passenger trains ended around the Second World War, but freight use went on into the 1990s. The Escanaba & Lake Superior used it as an office until 2004, when it was moved about 400 feet south to save it. It was listed on the National Register in 2005.

Town: Marinette probably takes its name from Marinette, the wife of fur trader William Farnsworth, remembered as one of the best traders in the Northwest. (NRHP nomination 04001485 - https://npgallery.nps.gov/NRHP/GetAsset/NRHP/04001485_text)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (National Register): women's waiting room 23.6 ft, agent / ticket office 15 ft, men's waiting room 23.6 ft, baggage and express in the south wing.

## ESTIMATE
Every height and roof slope, wing width 22 ft, exact places of openings, the first paint colours.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 7490 Marinette, Wisconsin Depot (ICC valuation photo, 1919)
- NRHP nomination 04001485, Milwaukee Road Depot, Marinette - https://npgallery.nps.gov/NRHP/GetAsset/NRHP/04001485_text
- Wikipedia, Marinette station (web)

## MPL items
- MPL MilwRoad 7490 Marinette, Wisconsin Depot (1919 ICC photo, VAL.DEPT_WI.SEC.5C_B200.FL2_01)

## Photos (not downloaded - links only)
- Marinette depot (ICC valuation) (1919; NoC-US (public domain in US)): https://content.mpl.org/digital/collection/MilwRoad/id/7490
- NRHP nomination photos (about 2004; NPS (public)): https://npgallery.nps.gov/AssetDetail/NRIS/04001485

## Historical society
Marinette County Historical Society (Marinette County Museum) (https://marinettemuseum.org/). Contact: email - mchs1932@gmail.com (shown at https://marinettemuseum.org/). Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Marinette_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Marinette.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Marinette_Depot.glb, viewer picture Blender / Renders / Fleet / Marinette_Depot.png).

## Open question
Original paint colours (not known).
