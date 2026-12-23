# Mobridge, S. Dak. - Milwaukee Road division point: depot (about 1907-09), roundhouse, coal elevator

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-10** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-10 Mobridge station.md.

Mobridge was laid out in 1906 where the Pacific Extension crossed the Missouri River (rails in 9 Sep 1906, lots sold from 3 Oct 1906; the name is said to come from the telegraphers' 'Mo. Bridge'). It was the Trans-Missouri Division point: superintendent and dispatchers, roundhouse with machine and car shops, a large yard, the Milwaukee hospital. The roundhouse later gave way to a wye; the coal elevator and water tower still stand (satellite, web). The depot's fate is not known (TDQ).

## Era chosen
**1909 (depot as in the 1909 photo, standard 24 x 60 plan; roundhouse and coal elevator about 1910)**. Reason: the only dated photo of the depot (1909) and the company standard plan that lists Mobridge; later depot changes or a newer depot not found (TDQ-1186).

## Sources (company first)
- Employes' Magazine (OCR 1913-1920): Apr 1913 (Mobridge roundhouse correspondent), May 1914 (new roundhouse foreman), Nov 1914 (Mobridge roundhouse picture), Dec 1915 (roundhouse electrician), May 1916 (Mobridge roundhouse and shops), Nov 1916 (general yardmaster at Mobridge), Mar 1918 (Mobridge car shop and roundhouse rosters), Jul 1918 (meeting at the depot park), Jun 1919 (brick lining of the roundhouse loose; turntable rails creep in hot weather; machine shop floor), Nov 1915 (Mobridge Hospital).
- MPL MilwRoad (private - in copyright, modelling only): 6203 (1902 standard 24 x 60 ft depot, J. U. Nettenstrom; Mobridge in its station list); 6669, 6673, 6676 Missouri River bridge at Mobridge; 9462 locomotive assignment lines east of Mobridge (1922).
- Web (marked): towns-and-nature blog 24 May 2025 (1909 depot photo from the Mobridge Tribune; yard photo with the coal elevator being built; 1967/69 USGS map: roundhouse replaced by a wye; coal and water towers stand); aboutmytrains blog (name, 1906 dates); SDPB (1924 highway bridge, Oahe 1959-60).
- Research Library (R:, 22 Dec 2026): annual reports 1876-1977 (text), Magazine 1913-1977 (catalogue text), Mar 1943 and Sep 1953 public timetables, 1919 Album sheet list, `Stations\` folders and the unsorted magazine depot plans - see the Research Library pass below.
- Photos (screen copies, modelling only): `RSW\reference\Station photos web\Mobridge\` with index.csv.

## Model (OpenSCAD) - FIRST SHAPES
Shared builder `_common/rsw_depot.scad`, in colour (PAINTS). SCALE 29 G, 48 O, 87 HO. Not cut into print sections. Every guessed number is marked ESTIMATE in the file headers.
Switches: depot DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in); roundhouse ROOF, INTERIOR.
- `OpenSCAD/Mobridge_Depot.scad` - 24 x 60 ft frame, gable roof on brackets with deep gable overhangs, band at the window heads, MOBRIDGE boards, track-side bay, chimney, platform. Interior (ESTIMATE): waiting room (benches, stove, ticket window), agent's office with the bay, freight and baggage room (scale, crates).
- `OpenSCAD/Mobridge_Roundhouse.scad` - 12 brick stalls (ESTIMATE), 85 ft turntable, steel-frame coal elevator and a water tank. Interior: pits, rails, smoke jacks, bench.
- Not modelled: yard tracks (renders use ESTIMATE tracks), freight house, shops, other yard buildings.

## Renders
Job `big_f2_1222` (22 Dec, rendered on Shops - aurora queue stuck): stills and Ektachrome copies to `Blender/Renders/Mobridge/`, GLBs `Blender/GLB/stations/Mobridge_Depot.glb`, `Blender/GLB/stations/Mobridge_Depot_inside.glb`, `Blender/GLB/stations/Mobridge_Roundhouse.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
Searched: annual reports 1876-1977, Milwaukee Road Magazine 1913-1977, timetables Mar 1943 / Sep 1953, 1919 Album sheet names, `R:\Research Library\RSW\Stations\` (no Mobridge folder), the unsorted magazine depot plans (none for Mobridge). No depot plan, size or later depot found - the model stays as it is.
- Magazine May 1914 p 10, "Construction Days at Pontis" (the Missouri River bridge site, May 1906); Oct 1939 (Pontis, "now Mobridge", 1906-08).
- Magazine Oct 1913 p 7: photo "Mobridge Station and Park" (a park beside the depot); Aug 1917: "Old Glory" raised over the depot park on 4 Jul 1917.
- Magazine Jun 1919 (safety meeting): roundhouse brick lining loose, turntable rails creep in hot weather, drop pit No. 1 in the Mobridge shop, coal dock, water tank, new icehouse; locomotive blacksmith shop steam hammer (Jul 1917).
- Magazine Jun 1922: "The depot at Mobridge is receiving a coat of paint" (colour not given). Jun 1924: roundhouse being painted (gray). Nov 1925: contract let for a hot-water washout plant; car department buildings painted. Jul 1928: Master Mechanic's office at Mobridge abolished 1 Jun 1928.
- AR 1936: at Mobridge the locomotive department facilities were consolidated in the roundhouse and the shop was electrified.
- Magazine Oct 1943: a U.S.O.-Red Cross canteen for servicemen riding the Olympian trains opened at Mobridge on 6 Aug 1943, run by the Milwaukee Road Women's Club chapter; about 500 served a day (canteen notes 1944-45).
- Timetables: Mar 1943 - Olympian (Nos. 15/16) stops (Mountain Time west of Mobridge); Sep 1953 - Olympian Hiawatha (15/16) and Columbian (17/18). 8 Lv/Ar entries in the two equipment sections.
- TDQ-1186 (later or brick depot): not settled - no new Mobridge depot appears in the annual reports or the Magazine.
