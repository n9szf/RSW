# Amberg, WI - Milwaukee Road depot

**HAND-BUILT** (rev 2, 16 Dec 2026, from the society photos) on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-16 by the nightly buildings task (second run of the day); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Built
about 1884 (Milwaukee & Northern; as Pike). Modelled as built.

## Still standing?
yes (about half of it) - Amberg Historical Museum Complex, moved about 2.5 blocks

## What is known
Milwaukee & Northern frame depot, board and batten, gable roof with gable brackets; later cut to about half its length and moved to the museum. Line: Superior Division, ex-Milwaukee & Northern main line Green Bay - Iron Mountain (Pembine 8 mi north).

## History
The Milwaukee & Northern reached the settlement then called Pike in 1884, after cutting through a granite outcrop the townspeople called the Cuts, and built a small frame depot with board-and-batten siding and a gable roof. An early photo shows the depot dwarfed by a granite company's stone shed, with a water tank to the west. The Milwaukee & Northern became part of the Milwaukee Road in 1893. Postcards show a 2 P.M. northbound train at the depot and young men leaving from it for service in the First World War. Later the depot was cut down to about half its length and moved to the Amberg Historical Museum Complex, where it still stands. The model shows it full length, as built; its length is an estimate.

Town: The town was called Pike until 1890, when it was renamed for William Amberg, a Chicago businessman who opened granite quarries there. (Wikipedia - Amberg, Wisconsin (web))

## Rev 2 - 16 Dec 2026 (from the Amberg Historical Society photos and Ken Jones's notes)
- Two rooms (Ken): agent + waiting room at the SOUTH end (x 0-24), freight room at the NORTH end (x 24-48). x = 0 is the south end.
- Vertical board-and-batten siding (battens 1 ft apart, skipped over openings), low rail kept as the belt course.
- Gable ends: stick-style king-post truss with tie beam, braces and barge boards; AMBERG board on both ends. No door in the north wall (Ken: not original).
- One chimney (was two); 24 ft wide (was 20); plate 15 ft with a 3 ft overhang (eave soffit about 11.7 ft; was 14 ft / 1.8 ft in rev 2b); roof about 0.9 in 1; floor 3 ft at dock height.
- Rev 2b (same day, Tom): the agent's bay came up through the roof slope (the builder's bay runs to the plate, but a steep roof drops its eave well below the plate). The bay is now 1.6 ft deep, inside the overhang, and stops at the soffit; doors 7 ft and windows 5.5 ft so their heads clear the soffit.
- Rev 2c (same day, Tom): battens now run on below every sill and above every window and door head (were left off over the full height of each opening), and on the bay below its glass.
- Rev 2d (same day, Tom, from the winter agent photo): the agent's bay is drawn in the station file now (walls to the soffit, battens, corner boards, belt and water table, a pair of tall sash windows on the front); flat maroon casings round every window (side boards, head board, drip cap, sill) and door (over the transom on passenger doors); belt rail lowered to the window-sill line (WAIN 2.2) - it crossed the middle of the windows.
- Rev 2e (same day, Tom): side windows in both angled faces of the bay. The bay is now 9.5 ft wide and 2.8 ft deep; to keep it under the eave the overhang is 3 ft and the plate 15 ft (eave soffit still about 11.7 ft). Eave brackets now show (builder draws them for overhangs of 2 ft or more).
- Rev 2f (same day, Tom): hung chimney - the brick starts on a wooden shelf about 12.5 ft up, hung from the roof by two boards, instead of a brick column from the floor; black iron stove with a round stovepipe rising, an elbow, and a run into a thimble in the chimney's side (ESTIMATE).
- Rev 2g (17 Dec 2026): repainted Milwaukee & Northern two-tone gray - light gray body #BDBDB6, dark gray trim #55585A (Tom, after Ken Jones, 17 Dec: the depot was always left in the M&N gray after the Milwaukee Road took it over; the museum's Cedarville flag stop has the same colours; the museum is now re-siding three sides in gray and keeping board-and-batten on the front). Orange and maroon dropped. Roof-off GLB added (Blender/GLB/stations/Amberg_Depot_inside.glb) and four close inside views (5 agent's corner, 6 bay over the counter, 7 stove and hung chimney, 8 freight room).
- Rev 2h (17 Dec, Tom): clear window glass - COL_GLASS #C9D8DE; GLB glass alpha 0.18; renders use full transmission (was dark #3F5866, read as solid).
- Rev 2h b (17 Dec): main wall opened into the agent's bay and the bay hollowed, with a floor and real window openings, so it shows from inside. Shared builder: floor 0.01 ft thicker so its top no longer sits level with the wall cut (that coplanar face rendered black). Rendered on Shops (aurora stuck): Blender/Renders/Stations/Amberg rev2h b, copied to Nightly as 'Amberg rev2 1216 - 1..8' and Fleet/Amberg_Depot.png. GLBs built in the chat.
- Raised freight dock across the north end; plank platform along the track, running well north; train-order semaphore (two blades, lamp, ladder) on a 38 ft mast at the track edge in front of the agent's bay; telegraph insulator bar under the track-side eave.
- Paint (16 Dec, superseded 17 Dec by rev 2g gray): orange #D8642F / maroon #741C1F, Tom's choice while the colours were unknown.
- Shared builder fix the same day: the belt course and water table were solid slabs that floored over every interior; now rings round the walls (affects all depots' inside views).

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Agent + waiting room in one room (Ken): benches along the town wall and back-to-back in the middle, stove piped to the chimney, an L-shaped ticket / agent counter closing off the agent's corner, telegraph table and chair in the bay, ticket case and safe. Freight room: scale and crates (shared builder). Fittings are ESTIMATE apart from the counters being in the agent's end.

## Sources
Company documents first, then government records, then web (marked).
- MPL Milwaukee Road Archives search 'Amberg' - only 1985 personnel directory page; no depot drawing
- Amberg Historical Society, Amberg Depot Exhibit: Milwaukee & Northern Railroad, https://amberghistory.org/virtual_exhibit/vex1/index.htm (web)
- T.P. Bruss photo caption 'MILW Amberg, WI Depot', 2014, https://mountie17.rrpicturearchives.net/showPicture.aspx?id=3995824 (web)
- michiganrailroads.com Amberg WI, https://michiganrailroads.com/stations-locations/163-marinette-county-wi/2292-amberg-wi (web)
- Wikipedia, Amberg Historical Museum Complex (web)
- Wikipedia, Amberg (CDP), Wisconsin (web)
- Milwaukee & Northern Historical Society, main line page https://www.mnrhs.org/the-railroad/historic-mn/main-line-fort-howard-menominee-river/ (web, not read)
- MPL items found: 4877 - Collection 03: CMStP&P Personnel by Address, 1985 - Page 115 (not a depot item)

## Historical society
Amberg Historical Society - sent 2026-12-16. Reply 2026-12-16 from Ken Jones, curator (Amberg Museum, amberghistory.org):
- No original plans or layouts exist.
- Original depot had two rooms: freight room on the north side (end), agent / waiting room on the south side (end).
- Ticket / agent counter and telegraph counter are original and still in the same place at the museum.
- Some windows were removed later; the door in the north wall is not original.
- The museum's video tour (web site) shows today's layout; the audio tour "A Bride for Jack Underwood" is tied to the train.
- He has more photos (not yet scanned) and offered to scan them after the holidays. Museum opens on request as well as in summer.

## Society photos (private - reference only, not for GitHub, kits or the Exchange)
Research Library\RSW\Stations\Wisconsin\Amberg\Photos (private):
1. "Depot at Amberg, Wis. #2-10" - track side and north gable end, loco 726 with a passenger train, about 1910. Vertical board-and-batten siding with a low rail; plain gable end with a stick-style king-post truss in the peak and an AMBERG board; eave brackets; one chimney; raised freight dock at the north end; plank platform; train-order semaphore on a tall mast at the agent's bay; telegraph insulator bracket on the wall.
2. "Granite Shed, Amberg, Wis" - the depot at its original place beside the Amberg Granite Co. shed, C.M.&St.P. stock cars on the siding (before 1928). Full original from Ken is 24.8 MB (too big to fetch; chat copy 2576 x 1932 filed).
3. Agent with a child and sled, winter - track side close up: tall windows, order-board bracket, downspout, cinder platform, freight dock beyond.

## Files
- OpenSCAD / Amberg_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS (M&N two-tone gray, set in the station file).
- Notes / Book page - Amberg.md, Notes / Story.json (viewer)
- Renders and GLB (rev 2): aurora Shops run 'Render Amberg rev2h b.bat' (17 Dec); aurora jobs amberg_rev2g_1217 / rev2h_1217 are stale - do not use their results - Blender / Renders / Stations / Nightly / 'Amberg rev2 1216 - 1..4'. First shape: aurora job nightly_buildings_1216b (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Amberg_Depot.glb, viewer picture Blender / Renders / Fleet / Amberg_Depot.png).

## Estimates in the model
ESTIMATE: length 48 ft and width 24 ft (roughly from photo 1; about half survives), plate 15 ft, roof pitch, the 24 + 24 room split, every opening, chimney place, dock and mast sizes, colours M&N two-tone gray per Ken Jones; exact shades ESTIMATE.

## Open questions
- Original full length / width (TDQ-897, TDQ-918). Room layout answered by Ken: two rooms (TDQ-915).
- Model fixes from the photos: TDQ-916 (siding, gables, one chimney), TDQ-917 (freight dock, platform, semaphore).

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
