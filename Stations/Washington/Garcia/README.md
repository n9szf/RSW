# Garcia, Wash. - Milwaukee Road depot and water tank

Item 6 of Tom's fourth Washington list (Candidate_Structures_4.md). Made 24 Dec 2026.

Garcia (said "GAR-sha") was a passing siding and train-order station on the Milwaukee Road's climb up the west slope of Snoqualmie Pass, King County. It was about 2 miles east of the Change Creek trestle, just past the Mine Creek trestle (USGS place point 47.4237 N, 121.6223 W, elevation about 1,630 ft). The old main line is now the Palouse to Cascades Trail. In 1914 agent James P. "Jim" Terry and his wife Jeanette, the second-trick operator, worked here. A note on the 1915 station map says the depot and outbuildings were later moved to a new location (the date is hard to read, perhaps 1928). By the early 1940s a track watchman lived in the old depot. Nothing stands today.

## The model
| Part | What it is | Era |
|---|---|---|
| Depot | One-storey frame depot, 40 x 24 ft, gable roof (8 in 12) with deep 3.5 ft eaves and rakes on knee braces, two brick chimneys at the ridge. Lap siding above a belt at the sills, narrow vertical boards below, flat pilaster boards, wide frieze, shingled gables with the GARCIA board. Squared operator's bay on the track side near the sign end | both |
| Interior | Agent's office with the bay (telegraph table, desk, safe, ticket case, stove), waiting room (benches, stove, track-side door) and the agent's living room at the far end (range, table, cupboard, bed, dresser). Roof lifts off; CUT = 2 cuts the walls at 7.5 ft | both (ESTIMATE) |
| Water tank | Round wood-stave tank on a 12-post timber tower with spout, ladder and a white level-gauge board. Typical: the RSW South Cle Elum 1910 tank shape | ERA 1 |

ERA 1 = 1914 (light gray, white trim; the Ainsworth photo). ERA 2 = early 1940s watchman's house (dark brown, light shutters on the bay, boarded windows; the CWU photo).

## Files
- OpenSCAD / Garcia_Depot.scad: master depot, uses Stations / _common / rsw_depot.scad for paint(), door() and on_face(). SCALE 87 HO (default), 48 O, 29 G; ERA 1 or 2; INTERIOR; CUT 0 / 1 / 2; PART "all" or a kit part (list in the file header).
- OpenSCAD / Garcia_Water_Tank.scad: the tank (PART "all", piers, tower, tank, roof, details; HALF 1 / 2 halves, 3-6 quarters for G).
- OpenSCAD / Kit / Garcia_Depot_G / _O / _HO.scad and Garcia_Water_Tank_G / _O / _HO.scad: stand-alone kit files (builder copied in). Remake them after a change with OpenSCAD / make_kit.py.
- STL / G, O, HO: one STL per kit part, pieces cut to a 240 mm bed (G tank in quarters, files Garcia_Tank_G_<part>_q1..q4). Depot parts are ERA 1 geometry; "boards" is the ERA 2 board-overs and bay shutters.
- Notes / Building_Instructions.md: kit guide. Notes / Garcia_review.jpg: OpenSCAD views.
- Reference photos and maps: RSW / reference / Stations / Garcia (garcia_sources.txt lists every source).
- Blender: RSW / Blender / render_garcia.py and "Render Garcia.bat" (10 stills to RSW / Blender / Renders / Garcia).

## Model sizes (body 40 x 24 ft, 47 x 31 ft over the eaves, ridge 21.6 ft; tank 26 ft across, about 38 ft high)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Depot body | 420 x 252 mm | 254 x 152 mm | 140 x 84 mm |
| Depot ridge | 227 mm | 137 mm | 76 mm |
| Tank height / width | 400 / 275 mm | 242 / 166 mm | 133 / 92 mm |
| Depot pieces (with floor) | 29 | 21 | 14 |
| Tank pieces | 17 | 5 | 5 |

## Known (from the photos)
- 1914 (sign end and track-side eave): gable end with lap siding, a wide light frieze, shingled gable, GARCIA board, 2-light-wide window toward the track side, knee braces under the rake and the deep side eave; the bay a few feet from that end; plank platform; the water tank just beyond, close to the track, spout raised, gauge board up its face.
- Early 1940s (whole track side): from the bay end, a window, the bay, the door with a panel over it and two steps, a window; two chimneys at the ridge about 3/8 and 2/3 along; two tall openings in the far end; ground falling away steeply behind.

## Estimates (to check)
- Every size: 40 x 24 ft plan, 11.5 ft wall, 8 in 12 pitch, 3.5 ft eaves were scaled from the door, the people and the siding.
- The whole town side (no photo): windows placed to suit the estimated rooms.
- The interior layout and furniture. The living room is a guess from the agent living on site and the two chimneys.
- Colours of both eras (black-and-white photos).
- The water tank: a typical Milwaukee tank, not measured. Its distance from the depot (the scene puts its centre 30 ft past the far end, 21 ft from the track centre).
- Compass and hand: the 1914 photo (its GARCIA board reads correctly) puts the bay right of the door seen from the track; the 1940s CWU photo has it left of the door. A building cannot be moved into its mirror image, so the CWU scan may be printed reversed. The model follows 1914 for both eras. The model only names the bay end and the far end.

## Sources
- PNR / Cascade Rail Foundation, Walt Ainsworth Collection WWAMP1973, "Milwaukee Road Garcia, Washington depot and water tank" (1914 per CRF): https://atom.pnrarchive.org/index.php/milwaukee-road-garcia-washington-depot-and-water-tank-undated
- Central Washington University, Ellensburg history 290, "Railroad Track Watchman Station" (early 1940s): https://digitalcommons.cwu.edu/ellensburg_history/290
- Station map, Garcia, Nov 4 1915, corrected to 1923, 2 sheets (GNRHS-NPRHA / PNR Plat 012315, 012316).
- Cascade Rail Foundation virtual tour, day 1 (names the Terrys): https://www.milwelectric.org/palouse-to-cascades-trail-virtual-tour-day-1/
- PNR place index (314 items, the rest are bridge drawings for FF102, FF108, FF110, FF112): https://atom.pnrarchive.org/index.php/garcia-wash
- MPL Milwaukee Road Archives: no station item. A lead: Milwaukee Road Magazine, January 1958, p. 6 (C. J. Delin, Electrification, Garcia).
- All archive photos and maps are "all rights reserved": reference only, ask before publishing.
