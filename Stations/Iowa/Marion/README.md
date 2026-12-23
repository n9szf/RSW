# Marion, Iowa - Milwaukee Road division point 1887-1918: 1888 brick depot with upstairs offices, roundhouse

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-11** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-11 Marion station.md.

Marion became a division point in 1887. The 1888 two-storey red brick depot held the waiting rooms and ticket office below and the superintendent's and dispatchers' offices above; a two-storey office wing was added in 1938. The roundhouse and shops east of town went to Atkins in 1918. Passenger trains ended 30 Apr 1971; in 1988 the depot's roof and some bricks became the City Square Park pavilion.

## Era chosen
**About 1911** (1888 depot as on the 1911 colour postcard, division point with its 15-stall roundhouse; before the 1938 office wing). Reason: the best-documented form (postcard in colour, Gazette description, HAER IA-28) and the division-point years.

## Sources (company first)
- Employes' Magazine (OCR 1913-1920): Apr 1913 ("the roundhouse, which has fifteen stalls, has been extended and enlarged", J. R. Slater, about 50 engines a day); Jun 1913 (train No. 3 at Marion depot); Feb-Dec 1915 (Marion Roundhouse News; freight house fire 21 Oct 1915); Jun 1916 (Marion roundhouse once a two-stall affair); Aug 1913 (double track Marion - Perry, signals).
- MPL MilwRoad: nothing for the Marion buildings (only 8423/8424 Van Horne depot "Marion Extension", 1960/1967 Iowa Division timetables).
- Government: HAER IA-28 (Chicago, Milwaukee & St. Paul Railroad Depot, 1104 Sixth Ave; photos, public domain); NRHP Marion Commercial Historic District (pavilion non-contributing).
- Web (marked): Cedar Rapids Gazette (Diane Langton) - builder Amos H. Connor, ~$30,000, red pressed brick, rooms, 1899 facilities (15-stall roundhouse, repair shops, sand house, yard office, coal chute, freight depot), 1988 roof move; HMdb marker (division point 1887-1918, 1938 extension, last trains); Wikipedia Marion station (Iowa); 1911 Kropp postcard 4971 (Wikimedia Commons).
- Research Library (R:, 22 Dec 2026): annual reports 1876-1977 (text), Magazine 1913-1977 (catalogue text), Mar 1943 and Sep 1953 public timetables, 1919 Album sheet list, `Stations\` folders and the unsorted magazine depot plans - see the Research Library pass below.
- Photos (screen copies, modelling only): `RSW\reference\Station photos web\Marion\` with index.csv.

## Model (OpenSCAD) - FIRST SHAPES
Shared builder `_common/rsw_depot.scad`, in colour (PAINTS). SCALE 29 G, 48 O, 87 HO. Not cut into print sections. Every guessed number is marked ESTIMATE in the file headers.
Switches: depot DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in); roundhouse ROOF, INTERIOR.
- `OpenSCAD/Marion_Depot.scad` - one-storey brick block 80 x 34 ft with a hipped skirt roof (10 ft track-side roof on posts), two-storey centre 40 x 28 ft under a steep hip, upper-floor bay under a cross gable toward the tracks, two chimneys, slate-gray roof. Interior: ladies' waiting room, ticket office, gentlemen's waiting room, baggage and mail room; stair; upstairs chief clerk, superintendent (bay), dispatchers' train-sheet tables. All sizes ESTIMATE. The full-depot STL export gives a non-manifold warning (fine for renders and GLB, not for printing).
- `OpenSCAD/Marion_Roundhouse.scad` - 15 frame stalls, 80 ft turntable; pits, rails, smoke jacks, bench. ESTIMATE.
- Not modelled: yard tracks (renders use ESTIMATE tracks), freight house, shops, other yard buildings.

## Renders
Job `big_f2_1222` (22 Dec, rendered on Shops - aurora queue stuck): stills and Ektachrome copies to `Blender/Renders/Marion/`, GLBs `Blender/GLB/stations/Marion_Depot.glb`, `Blender/GLB/stations/Marion_Depot_inside.glb`, `Blender/GLB/stations/Marion_Roundhouse.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
Searched: annual reports 1876-1977, Milwaukee Road Magazine 1913-1977, timetables Mar 1943 / Sep 1953, 1919 Album sheet names, `R:\Research Library\RSW\Stations\` (no Marion folder), unsorted magazine depot plans (none for Marion). No plan or sizes found - the 1911 model stays as it is.
- Annual reports, construction accounts of the mid-1880s (in the 1886 report): "Round House, Buildings, Yard, etc., at Marion" $60,796.13 and $38,178.28 (two years), "Buildings and Yard at Marion" $15,942.90, "Yard Improvements, Marion" $12,592.56, and "Change of Line, Marion to Cedar Rapids" $89,790 / $94,453 - the division-point works of 1885-87.
- Magazine Apr 1917: the roundhouse men "hope that next winter we will be in our new quarters at Atkins" (move to Atkins, 1917-18).
- Magazine Dec 1923 p 41: "An addition is being built onto the east end of the Marion passenger station for the use of the express company."
- Magazine Oct 1929: "The new addition to the east end of Marion passenger station is being rapidly erected." (The HMdb marker gives an extension in 1938 - the company dates are 1923 and 1929; TDQ-1189 stands.)
- Magazine Feb 1930: the train dispatcher's office was painted; offices moved to the rooms upstairs in the west end of the depot. Jan 1932: new tree in the depot park. 1936: Iowa Division superintendent's headquarters at Marion.
- Timetables: Marion (for Cedar Rapids) on the Chicago - Omaha main line - Mar 1943 and Sep 1953: the Midwest Hiawatha and The Arrow (Nos. 107/108); 15 Lv/Ar entries in the two equipment sections.
