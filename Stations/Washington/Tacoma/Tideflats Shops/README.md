# Tacoma, Wash. - Milwaukee Road Tideflats shop and yard buildings (1916)

The Chicago, Milwaukee & St. Paul's Pacific Coast terminal on the Tacoma tideflats ("Tacoma Sound Terminal" on the valuation photos): the main yard, car shops and roundhouse of the Coast Division. Folder made 9 Dec 2026 (item 8 of Candidate_Structures_2.md). The Tacoma passenger depot is in the sister folder Tacoma / Passenger Depot (another thread).

All nine buildings are gone. Google Earth (Sept 2025 imagery, Reference / Google_Earth_Sep2025_Tideflats_yard_site.jpg) shows Tacoma Rail tracks, container and auto storage along Milwaukee Way where the yard was.

## What the model is
Nine small wood (and one iron) yard and shop buildings, each a separate kit, all in one OpenSCAD file. A good family of small kits for a yard or shop scene.

| Key (BLDG) | Building | MPL photo | Size (ft) | G 1:29 mm | O 1:48 mm | HO 1:87 mm |
|---|---|---|---|---|---|---|
| yardoffice | Yard Office (arched roof) | 9523 | 36'6" x 12', wall 9'6" | 384 x 126 | 232 x 76 | 128 x 42 |
| carinsp | Car Inspectors Office + plank deck | 9527 | 33' x 16'6", wall 9' | 347 x 173 | 210 x 105 | 116 x 58 |
| weld | Blacksmith Shop (Welding Shop) | 9505, 7937 (1977) | 30' x 20', wall 12' | 315 x 210 | 190 x 127 | 105 x 70 |
| bbsmith | Blacksmith Shop (B&B dept.) | 9511 | 20' x 15', wall 10' | 210 x 158 | 127 x 95 | 70 x 53 |
| storesm | Store House on the dock + lean-to | 9488 | 16' x 15', wall 6'6" | 168 x 158 | 102 x 95 | 56 x 53 |
| storelg | Store House + platform | 9497 | 86' x 24', wall 8' | 904 x 252 | 546 x 152 | 301 x 84 |
| carp | Carpenter Shop + 24' annex | 9525 | 90' x 24' (+24' x 24'), wall 10'6" | 1198 x 252 | 724 x 152 | 399 x 84 |
| lunch | "Milwaukee Lunch" (two buildings, wood shed, privy) | 9533 | 12' x 30'6" + 16' shed + 28'6" x 24' | 788 x 252 | 476 x 152 | 263 x 84 |
| corr | Blacksmith Shop, corrugated iron | 9534 | 12' x 10', wall 7' | 126 x 105 | 76 x 64 | 42 x 35 |

ERA 1 = 1916 colours (guess). ERA 2 = 1977 colours (light grey, white trim, from MPL 7937). ERA 2 is the default.

## Files
- OpenSCAD / Tacoma_Tideflats_Shops.scad: the master model, stand-alone (no library, no BOSL2). Set BLDG to a key above (or "yard" for all nine as a scene), SCALE 29 G, 48 O, 87 HO, PART "all" (assembled, coloured) or a kit part: "walls", "roof", "base" (floor plates and platforms), "details" (ventilators, pipes, stack, chimney, bin). SECTION = n prints one piece only.
- OpenSCAD / Kit / Tacoma_Tideflats_Shops_G.scad, _O.scad, _HO.scad: the same file with SCALE preset for each kit.
- STL / G, O, HO: Tideflats_<key>_<part>_<scale>.stl for every building and part (108 files). Each STL holds every piece of the part side by side; use "split to objects" in the slicer. Every piece fits a 240 mm bed.
- Notes / Building_Instructions.md: kit guide for G, O and HO.
- Notes / Tideflats_Shops_review.jpg: OpenSCAD views of the yard scene and each building.
- Blender / render_tideflats.py and "Render Tideflats Shops.bat": own render script (does not touch any shared script). Pictures go to Renders.
- Reference: the Google Earth view of the site today. The MPL photos are not copied here (see Sources).

## Known (lettered on the 1916 ICC valuation photos)
Size, wall height, siding, roofing and the main doors and sash of each building, as in the table and the file header. Locations are given as offsets from stations of the survey line (for example the Yard Office 76 ft right of Sta. 995+60).

## Estimates in the model (to check)
- Roof pitches, overhangs and the yard office arch rise (1'5").
- Every opening on a wall the photo does not show, the place of every opening (scaled from the photos), sash light counts, sills.
- Ventilator, pipe, stack and chimney places and heights; platform sizes.
- Lunch house layout (wood shed and privy places; the 24 ft building set flush with the 12 ft one); carpenter shop annex place; the B&B blacksmith shop shed roof falls 1'6" to the rear.
- The yard scene layout (BLDG "yard"); the real places can be worked out from the station numbers on the photos with a track chart.
- All colours. 1916 colours are a weathered grey-brown guess.

## Sources
- Milwaukee Public Library, Milwaukee Road Archives, Valuation Department records MRAC 14: "ICC Photographs of Valuation Section 5A, Tacoma, WA", 1916, item 9536 (54 photos): https://content.mpl.org/digital/collection/MilwRoad/id/9536 . Used: 9523, 9527, 9505, 9511, 9534, 9488, 9497, 9500, 9525, 9533. Also in the set: bunk houses, tool house 9512, hand car repair shop 9521, car repair shops 9514/9516/9522, switchman's locker house 9524, section foreman's office 9526, water tank 9531 and more (future kits).
- MPL 1977 slides: 7913 and 7929 "Tacoma Tideflats Yard", 7937 "Welding Shed at Tideflats Yard" (colour). MPL 6738 and 6731: 1970 Tacoma aerial survey (not yet studied).
- Flickr (leads for the later yard): blair.kooistra "WAM arrives Tideflats, December 11, 1976" https://www.flickr.com/photos/120320833@N02/34397189246/ and "Milwaukee Road, Tacoma, WA" https://www.flickr.com/photos/120320833@N02/54129313475/ ; Lever_Frame "Milwaukee in Tacoma" https://www.flickr.com/photos/23688072@N06/50681357516/
- Google Earth, Milwaukee Way, Tacoma (imagery 17 Sept 2025).
- MPL rights: the ICC photos are marked No Copyright - United States; reproductions through MPLArchives@milwaukee.gov.

## Interior (nightly buildings 2026-12-18, interior backfill)
INTERIOR = true (PART "all"): fittings in all nine buildings (walls were already hollow with openings and floors): yard office counter, desks, train-order table, stove; car inspectors' lockers, bench, desk; welding bench, cylinders and table; forges, anvils and quench tubs in both blacksmith shops; shelving in the store houses; carpenter benches, saw table, lumber rack; Milwaukee Lunch counter with stools, back bar, range, tables and chairs. All ESTIMATE. DEPOT_ROOF = false leaves off roofs and roof-top extras. Kit files unchanged. GLB built at SCALE 29 in the job copy (file default stays 87).
GLB Tacoma_Tideflats_Shops.glb (new name) and viewer picture in aurora job nightly_buildings_1218.
