# Austin, Minnesota - Milwaukee Road division point: depot and Depot Hotel, roundhouse and shops (era about 1918)

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-25** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-25 Austin station.md.

The railroad from Owatonna reached Austin on 14 Oct 1867; Austin became a division point and junction of the Milwaukee's Iowa & Minnesota lines, with a 20-stall roundhouse (torn down 1955), shops, coal plant and power house. The old depot was a combined DEPOT / HOTEL (1896 map) - a three-storey brick Second Empire building by the yard, with a footbridge over the tracks. It was replaced by a one-storey concrete and masonry passenger depot completed in 1941 and dedicated 15 Apr 1942 (company sources - the web date 1958 is wrong; today the license bureau); the last train left in 1983. The old depot-hotel is gone.

## Era chosen: about 1914-18
Reason: best documented - the 1918 ICC valuation photos (public domain) of the roundhouse, yard and shops, the Employes' Magazine 1913-1919 notes, and the postcards of the depot-hotel of the same years.

## Sources (company first)
- Employes' Magazine (OCR text in RSW\Processed\Magazine OCR 1913-1920): Jul 1913 (Austin round house; shops being enlarged; first flue and side-sheet work in the B-2 engines; mechanical coal shed); Mar, May, Jul, Oct 1914 (roundhouse and shop foremen); Jun 1914 ("Mrs. George Sutton of the Depot Hotel"); Apr 1914 (blizzard story, train No. 2 out of Austin).
- MPL MilwRoad ICC valuation photos 1918 (public domain, ICC "Minnesota 9"): 7415 roundhouse and yard, 7416 coaling plant, 7419 power house, 7420 roundhouse; 8825 coaling stop 1950.
- Annual reports 1876-1977 and Milwaukee Road Magazine 1913-1977 (Research Library text, searched 22 Dec) - see the section below.
- Web, marked: west2k.com Mower County stations (1896 depot/hotel, 1958 depot, freight house place, postcards); Austin Daily Herald 2017 (railroad 1867, 20-stall roundhouse razed 1955, last train 1983).
- Photos: RSW\reference\Station photos web\Austin\ (index.csv).

## Model (OpenSCAD) - FIRST SHAPES, SCALE 29 G / 48 O / 87 HO
- `OpenSCAD/Austin_Depot.scad` - 110 x 42 ft, two brick storeys (round-arched windows drawn square) and a mansard with arched dormers, cornice, chimneys, brick platform, footbridge over the yard (switch BRIDGE). Interior: women's and general waiting rooms, ticket office, hotel dining room (tables), baggage room; second floor with hotel rooms along a corridor (beds), stair. Switches DEPOT_INTERIOR, DEPOT_ROOF (off also removes the upper floor to look in). Light brick colour from the postcards (ESTIMATE).
- `OpenSCAD/Austin_Roundhouse.scad` - 20-stall brick roundhouse, 85 ft turntable, smoke jacks, pits; gabled brick machine shop with lathes and a pit; power house with a 110 ft stack. Switches ROOF, INTERIOR.
- All sizes ESTIMATE (no plan found).

## Renders
Aurora job `big_f1_1222`: stills to `Blender/Renders/Austin/`, GLBs `Austin_Depot.glb`, `Austin_Depot_inside.glb`, `Austin_Roundhouse.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
Searched: annual reports 1876-1977 (Research Library\RSW\Annual Reports\Text), Milwaukee Road Magazine 1913-1977 (catalog text zips), Mar 1943 and Sep 1953 public timetables, the Stations folders, the 1919 Album sheet names and the magazine-plans folder. No plan of the Austin depot-hotel, roundhouse or shops was found (no Album sheet, no MPL sheet in the Research Library).
- AR 1879 and 1886 (capital tables): "Shops, Austin" $28,458.53 - the shops were among the road's early capital works.
- Magazine Jul 1913: the Austin shop "is being enlarged" to help repair the 425 engines of the Northern District; new mechanical coal shed and sanding plant authorized.
- Magazine Mar 1915: the new power house at Austin is going up; all but one boiler moved from the old house; Mrs. George Sutton of the Depot Hotel (the depot-hotel still in use).
- Magazine Aug 1918: a viaduct (footbridge) had been provided at the Austin shops; roundhouse No. 2 mentioned (two roundhouses at Austin?).
- Magazine Nov 1918: new offices for the S.M. Division headquarters at Austin completed.
- **AR 1941: "A new one-story concrete and masonry passenger depot with platforms and station driveway was completed at Austin, Minnesota."** Magazine Oct 1941 (ready about 1 Nov); Mar 1942 (freight office force moved into the new passenger station); **May 1942: "Austin Passenger Station Is Dedicated" - open house 15 Apr 1942** with Trustee H. A. Scandrett and other officials. This is the depot that stands (license bureau); the earlier web date "1958" is wrong.
- Magazine Sep 1945: new freight house platform at Austin. AR 1963: VHF radio base station at Austin.
- Timetables: Austin appears in 3 Ar/Lv lines of the Mar 1943 equipment pages and 5 of the Sep 1953 pages (column layout makes the train names uncertain).
- Model: unchanged (era about 1918, before the 1941 depot). TDQ-1231's "1958 depot" means this 1941-42 depot.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures) 1960: the later low brick depot (see TDQ-1231), not the depot-hotel modelled. Model not changed.
