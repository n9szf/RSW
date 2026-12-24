# Chehalis, Wash. - Milwaukee Road (Puget Sound & Willapa Harbor Ry) passenger depot

One-storey wood frame depot with a hip roof, built about 1914-16 when the Puget Sound & Willapa Harbor Railway (the Milwaukee Road's Willapa Harbor subsidiary) laid its Maytown - Raymond line through Chehalis. It stood on the east side of the Milwaukee track just south of West Street, between the track and State Street (now State Avenue), about 46.6659 N, 122.9733 W (computed from the 1921 map, +- 30 ft). A separate frame freight house stood north of West Street and a round wooden water tank south of the depot. The depot was still in use on 4 March 1953; no removal date was found. The site is an open parking lot in 2025 imagery. Folder made 24 Dec 2026 (item 7 of Candidate_Structures_4.md).

This replaces the 19 Dec 2026 first-shape model (60 x 24 ft gable roof, a guess). The 1921 Northern Pacific station map and the postcard show a much longer hip-roofed building.

Do NOT model from the Chehalis-Centralia Railroad's museum depot: it is said to be a Milwaukee building moved from downtown in 1995, but it is about 60 x 22 ft with no bay and a different roof, so it is not this depot.

## What the model is
| Model | Status | Basis |
|---|---|---|
| Chehalis passenger depot | Kit parts for G, O and HO, interior, two eras | 1921 NP station map outline (scaled), 1910s postcard, 1953 photo |

ERA 1 (default) = as built, 1910s (postcard): open porch on posts at the north end; light body, white trim, dark sash (colours ESTIMATED from the postcard tones).
ERA 2 = 1953: the porch closed in behind its columns with wainscot, clapboard and windows (the near corner from the 1953 photo, the rest a guess), Milwaukee standard light gray with dark gray trim (colours ESTIMATED).

## Interior
INTERIOR = 1 draws a fitted interior (ESTIMATE, no plan found): baggage room 0-28 ft from the south end (scale, baggage truck, trunks, stove under the chimney), general waiting room 28-47 ft (benches, stove), agent's office 47-66 ft (telegraph table at the track bay, desk at the street projection, safe, ticket cases, ticket windows with grilles into both waiting rooms), ladies' waiting room 66-94 ft (benches, back-to-back bench, stove). The outside walls are lined cream inside. CUT = 1 takes the roof, chimney and name boards off; CUT = 2 also cuts every wall at 7.5 ft. Kit part "interior" replaces "floor". The roof is a separate set of panels, so the finished model's roof lifts off.

## Files
- OpenSCAD / Chehalis_Depot.scad: the master model, uses Stations / _common / rsw_depot.scad. SCALE 87 HO (default), 48 O, 29 G. PART "all" draws it assembled and in colour; the kit parts are listed in the file header.
- OpenSCAD / Kit / Chehalis_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files (builder copied in). Remake them with OpenSCAD / make_kit.py after any change to the master ("python make_kit.py stl" also re-exports every STL).
- STL / G, O, HO: one STL per kit part (ERA 1; porch_glazing is ERA 2). Every piece of a part sits side by side; pieces fit a 240 mm bed.
- Notes / Building_Instructions.md: build guide for all three scales. Notes / Chehalis_Depot_review.jpg (ERA 1 and 1953 views) and Chehalis_Depot_interior_review.jpg (roof off / walls cut).
- Notes / Book page - Chehalis.md and Story.json: from the 19 Dec first-shape model, now out of date (sizes and roof).
- Reference: postcard, 1953 photo, 1921 NP station map sheets and enlarged crops, present site, valuation report, sources.txt. Most are "all rights reserved": for modelling only, do not republish.
- Blender renders: RSW / Blender / render_chehalis_depot.py and "Render Chehalis Depot.bat". Pictures go to RSW / Blender / Renders / Chehalis Depot.

## Model sizes (body 94 x 25 ft, baggage part 19 ft deep, 118 ft with the porch; roof 127 x 34 ft over the eaves)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Body | 988 x 263 mm | 597 x 159 mm | 329 x 88 mm |
| With porch | 1240 mm | 749 mm | 413 mm |
| Ridge height above grade | 227 mm | 137 mm | 76 mm |
| Track platform | 1450 x 147 mm | 876 x 89 mm | 483 x 49 mm |

## Known
- Plan from the 1921 Northern Pacific station map, Chehalis (title Aug 1920, checked Jan 1921, 1 in = 100 ft), scaled off the scan (+- 3 ft; NOT written dimensions): enclosed body about 94 ft long; main part about 25 ft deep; the south 28 ft narrower, about 19 ft deep; open porch at the north end about 24 x 19 ft; track-side bay about 15 ft wide; street-side projection about 20 ft wide.
- Postcard (track side, north to the left): hip roof with breaks where the main part meets the narrower south part and the porch; three-sided track bay; round columns on sill-high pedestals at the porch and beside the two passenger doors, which are three steps up; solid baggage doors under a small-paned transom; heavy rafter ends under a white eave edge; wide eaves on exposed rafter ends with knee braces; one brick chimney; narrow clapboard above a band of wider boards up to the window sills; columns at the porch; "CHEHALIS" board on the south end of the roof. Track side from the north: porch posts, triple window, passenger door, bay, passenger door, window, window, wide baggage door with transom. South end: one high band window.
- 1953 photo: chimney, roof break and bay still there; round wooden water tank with spout beyond the depot.
- PS&WH valuation report: frame passenger depot and a separate freight depot, both on concrete foundations, and a water station at Chehalis.

## Estimates in the model (to check)
- Floor 1'-9" above grade (platform 6 in), wall plate 12 ft over the floor, roof pitch 7 in 12, eaves 4'-6".
- The narrow south (baggage) part is set in 2 ft on the track side and 4 ft on the street side, read off the 1921 outline (the postcard shows the step in the track-side eave and the short diagonal hip above it). The porch is set in 5 ft on the track side and 2 ft on the street side, also from the outline; the 1953 photo shows the matching eave step at the north end.
- Track bay 13 ft wide at the wall, 3'-6" deep, three-sided with 45 degree sides (postcard and map show angled sides); street projection 20 x 3 ft, squared (no photo). Both kept under the eave; the map gives 4-5 ft and 3-4 ft, rough.
- Column places and sizes at the porch and the two track-side entrances; three entrance steps; the 1953 porch walls beyond the corner the photo shows.
- Opening places along the track side (read off the postcard in perspective, +- 2 ft); every street-side and end opening except the south band window; doors 3'-6" x 7'-6" with transoms, windows 3 x 6'-6" one-over-one.
- Chimney place (on the baggage-part ridge 25 ft from the south end, just south of the roof break, as the postcard), the room layout, the north name board, the 1953 glazed porch, all colours.

## Sources
- Postcard "Puget Sound & Willapa Harbor R R Depot, Chehalis, Wash", undated (1910s). Walter W. Ainsworth Collection, Cascade Rail Foundation; Pacific Northwest Railroad Archive WWAMP2331.
- "Milwaukee Road 1241 at Chehalis, Washington, on March 4, 1953", Stan F. Styles, Ed Austin Collection, Cascade Rail Foundation item 2290.
- Northern Pacific station map, Chehalis, sheets 4 and 5 of 5 (PNR Archive Plat013160, Plat013161; GNRHS-NPRHA Joint Archives).
- Puget Sound & Willapa Harbor Ry valuation section Washington 1 (Michael Sol collection, milwaukeeroadarchives.com).
- Esri World Imagery 2025-02-27 (site today). OpenStreetMap street crossings used to check the map scale.
- MPL MilwRoad: no Chehalis item. Flickr: no photo of the original depot.
- Leads not opened: Sanborn maps of Chehalis 1924 and 1924-45 (Library of Congress, not online); Lewis County Historical Museum, Chehalis.
