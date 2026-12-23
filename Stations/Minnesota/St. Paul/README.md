# St. Paul, Minnesota - St. Paul Union Depot (1917-1926) as the Milwaukee Road used it

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-09** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-09 St. Paul station.md.

St. Paul Union Depot was owned by the St. Paul Union Depot Co. (1879) for the nine railroads into St. Paul, the Chicago, Milwaukee & St. Paul among them; the Milwaukee's Chicago - Twin Cities trains (Pioneer Limited, Hiawathas) and its Olympian stopped here on the way to and from Minneapolis. First depot 1881, burned 1884 and 3 Oct 1913. The present depot by Charles S. Frost was built 1917-1926 (ticket lobby open 1 Mar 1920, waiting room complete Jan 1926). Closed 1971; renovated 2012; Amtrak back since 2014.

## Era chosen: 1926-1940s (depot complete, heaviest Milwaukee service)
Reason: the form the Hiawathas used, and the one the 2013 NRHP nomination describes. The 1913 fire ruins and the post-1978 mail-deck changes are not modelled.

## Sources (company first)
- Company: see the Research Library pass below. Magazine OCR 1913-1920 (RSW\Processed): Jan 1915 "construction work on the new St. Paul depot will force the removal of the lower yard" (new Pig's Eye yard); Nov 1916 ties in the Union Depot yard. MPL MilwRoad: only "City Ticket Office St. Paul" photos (7129, 7135, 7139) - not the depot.
- Government: NRHP 74001040 (head house, 1974); NRHP nomination 2013 for the concourse, waiting room and train deck (npgallery 5bcfdc71-...): materials, bays, deck columns (30 in, 21 ft centres, 12-15 ft), 20 passenger + 4 freight tracks, platforms about 19 ft 6 in, butterfly canopies, stair towers (7 + 2), dates of each phase. City of St. Paul HPC file 13-022.
- Web, marked: MNopedia (company, dates, rooms: ticket office, baggage, Western Union, Travelers Aid, barber, drug store, coffee shop, dining room, newsstand; mail transfer); Wikipedia (18 tracks / 9 platforms, 282 movements a day in the 1920s, milepost 0); uniondepot.org fact sheet; Wikimedia Commons (1920s postcard, 2015 waiting room).
- Photos (screen copies): RSW\reference\Station photos web\St. Paul\ (index.csv).

## Model (OpenSCAD) - FIRST SHAPE, simplified, SCALE 87 (HO) by default (the complex is about 800 x 650 ft)
`OpenSCAD/St_Paul_Union_Depot.scad` on the builder's paints. Switches DEPOT_INTERIOR, DEPOT_ROOF, PLATFORMS.
- Head house 300 x 100 ft, 56 ft, limestone, Doric portico of 10 columns, raised attic, nine skylights; Main Hall interior with ticket booth on the south wall, restaurant counter, benches. Wings: ground floors hollow, offices above not drawn.
- Concourse 80 x 130 ft, two storeys over Kellogg Blvd on steel columns, red brick, four sawtooth monitors; benches.
- Waiting room 70 x 420 ft over the tracks, red brick, barrel vault, three monitors, arched windows (drawn square), seven gates to brick stair towers; pink terrazzo, rows of benches.
- Train deck 24 ft below, 9 platforms on 46 ft centres, 600 ft long, butterfly canopies, rails.
- ALL sizes ESTIMATE (no plan found). Which tracks the Milwaukee used is unknown (TDQ).

## Renders
Aurora job `big_f1_1222`: stills to `Blender/Renders/St. Paul/`, GLBs `St_Paul_Union_Depot.glb`, `St_Paul_Union_Depot_inside.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
Searched: annual reports 1876-1977, Milwaukee Road Magazine 1913-1977 (Research Library text), Mar 1943 and Sep 1953 timetables, the Stations folders (only a Minneapolis folder in Minnesota), 1919 Album sheet names, magazine-plans folder. No plan or size of the Union Depot was found, and nothing says which tracks the Milwaukee used.
- AR 1907, 1918, 1939, 1959: the road held St. Paul Union Depot Co. stock and, with the other owners, guaranteed the Depot Co.'s bonds jointly (1939 AR) - the Milwaukee was a part owner.
- Magazine Jan 1915: construction of the new St. Paul depot forces the removal of the lower yard (new Pig's Eye yard).
- **Magazine Jun 1925 ("Along the C. M. & St. P." - Twin Cities to Winona): train No. 6 runs onto "the tracks of St. Paul's new union depot, ... although not yet completed in full"; passengers have time to step up into "its grand concourse and waiting rooms"** - so the Milwaukee used the new deck in 1925, before the waiting room was finished (Jan 1926).
- Magazine Oct 1941 p 12: new Terminal Recreation Center on the second floor of the Union Depot (photo).
- Magazine May 1954: a state display in the main lobby of the St. Paul Union Station.
- Magazine May 1960: new electronic mail sorting installation at the St. Paul Union Station.
- Magazine Mar 1961: new Terminal Restaurant and Coffee Shop (Gates chain) opened in the depot on 16 Mar 1961.
- Timetables: St. Paul in about 11 Ar/Lv lines of the Mar 1943 equipment pages and 17 of Sep 1953 (Pioneer Limited, Hiawathas, Olympian / Olympian Hiawatha, Columbian).
- Model: unchanged (TDQ-1234 still open). The Minnesota Historical Society's St. Paul Union Depot Co. records remain the best lead for the track deck plan.
