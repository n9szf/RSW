# Green Bay, Wis. - Milwaukee Road passenger depot (1898), freight house and roundhouse

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-23** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-23 Green Bay station.md.

Green Bay was the Superior Division's headquarters town (division offices, chief dispatcher, district master mechanic) with a yard, roundhouse and shops, on the Milwaukee - Green Bay - Ontonagon line. The 1898 passenger depot at 400 S. Washington St. (east bank of the Fox River) handled passengers 1898-1938 and again from 30 June 1945, went to the city in 1957 and stands today (NRHP 1996; Greater Green Bay Community Foundation since 2022). A later frame depot at the Oakland Ave yard (about 1932-38) is gone, as are the yard buildings (shop removed about 1992-95).

## Era chosen: about 1915-20 (depot as built, roundhouse and shops busy)
Reason: the depot is documented as built (NRHP); the Employes' Magazine 1914-1920 mentions the passenger station, roundhouse and shops. Later changes (marquee, canopy cut back 1948-57, the Oakland Ave depot) are not modelled.

## Sources (company first)
- Employes' Magazine (OCR text in `RSW\Processed\Magazine OCR 1913-1920`): Sep 1914 and Oct 1918 (Superior Division safety meetings at Green Bay, roundhouse foreman A. A. Woodruff); Nov 1916 (day baggageman, Green Bay passenger station); Dec 1916 (wiring of the roundhouse and shops finished); Apr 1918 (passenger station platform settling, to be repaired; ice house platform; new smokestack for the shops); Jun 1919, Jan and Apr 1920 (division offices, storekeeper).
- MPL MilwRoad: only photo 6948 "Chippewa-Hiawatha at Green Bay" (not seen; private - in copyright). No drawings found.
- Research Library (searched 22 Dec, see the section below): annual reports 1876-1977, Magazine 1913-1977 (text), 1943 and 1953 public timetables, 1919 Album index (no Green Bay sheet).
- Government: NRHP 96000906, Milwaukee Road Passenger Depot (Della G. Rucker, 1996) - form, materials, canopy, fireplaces, dates, builders; WHS AHI 2241.
- Web, marked: Wikipedia (Green Bay station); HMdb marker 43821 (Alley Track 1889, 1873 arrival); Clio 113580; Trains.com forum (Oakland Ave yard, depot and shop, white-over-black colours in the WC era). Photos: Wikimedia Commons (today), in `RSW\reference\Station photos web\Green Bay\`.

## Model (OpenSCAD) - FIRST SHAPES
Shared builder `_common/rsw_depot.scad`. SCALE 29 G, 48 O, 87 HO. Not cut into print sections.
- `OpenSCAD/Green_Bay_Depot.scad` - main block 75 x 30 ft side-gabled with stepped parapet gables, south baggage wing 40 x 26 ft hipped, entrance pavilion with gable, oculus and finial on Washington St, tan brick on a dolomite base, round-arched windows, two tall chimneys, track-side veranda on cast-iron posts from 40 ft past the north end to 5 ft past the south end (switch CANOPY). Colours from today's photos (brick #C9A66B, stone #A8A398, roof #4A3A30).
  Interior (DEPOT_INTERIOR true; DEPOT_ROOF false to look in): general waiting room with the north-wall fireplace (NRHP), ticket / stationmaster's office with fireplace, women's waiting room, baggage and express wing (cart, trunks, counter, scale). Room order ESTIMATE.
- `OpenSCAD/Green_Bay_Freight_House.scad` - 200 x 40 ft frame freight house with office, docks, freight-room interior. All ESTIMATE (only its existence and place south of the depot are known).
- `OpenSCAD/Green_Bay_Roundhouse.scad` - 10 brick stalls, 85 ft turntable, pits, smoke jacks. All ESTIMATE (switches ROOF, INTERIOR).

## Renders
Aurora job `big_f6_1222` (22 Dec): stills and Ektachrome copies to `Blender/Renders/Green Bay/`, GLBs `Blender/GLB/stations/Green_Bay_Depot.glb`, `Green_Bay_Depot_inside.glb`, `Green_Bay_Freight_House.glb`, `Green_Bay_Roundhouse.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
Company facts found (annual reports = AR, Milwaukee Road Magazine = Magazine):
- AR 1899: coal dock at Green Bay built ($41,549).
- Magazine Mar 1914 (Superior Division headquarters feature): the second floor of the "old depot" held the trainmaster's and chief dispatcher's offices, the agent and the freight business were on the first floor; the Green Bay Shops inspected and repaired about seventy engines a month.
- Magazine Dec 1916: roundhouse and shops wired for electric light. Apr 1918: new smokestack for the shops; ice house platform repaired; passenger-station platform settling.
- AR 1938 and Magazine Dec 1938: the Green Bay enginehouse improved - stalls lengthened to 100 ft for heavy freight locomotives (AR: 5 stalls; Magazine: six new 100 ft stalls with six new pits, automatic draft appliances).
- AR 1941, Magazine Sep 1941 - Feb 1942: machine shop addition built onto the roundhouse, machinery moved from the old shop, new roundhouse foreman's office. AR 1944: steam heat from the roundhouse addition to the shop buildings. Magazine Apr 1944: new turntable in service 7 Mar 1944. Dec 1957: terminal facilities consolidated at Green Bay Shops.
- Magazine Oct 1939 and May 1942: the Oakland Ave. station modernised (new water system) and repainted - the yard depot existed by 1939 (TDQ-1226).
- Timetables: Mar 1943 - the Chippewa (Nos 21/14), the Copper Country Limited and Nos 19/10 Chicago - Milwaukee - Green Bay; Sep 1953 - the Chippewa-Hiawatha (Nos 101-21 / 14) and the Copper Country Limited (Nos 9-8 / 10).
- Not found: any plan or size of the 1898 depot, the freight house or the roundhouse (TDQ-1225 stays open; the roundhouse first shape is consistent with a 1938 lengthening to 100 ft). The models are unchanged.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures) 1954: the platform shelter at Green Bay Shops, not the depot. Model not changed.
