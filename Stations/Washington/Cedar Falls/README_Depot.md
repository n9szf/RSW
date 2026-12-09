# Cedar Falls, Wash. - Milwaukee Road depot (c. 1910)

Item 13 of Tom's third Washington list (Candidate_Structures_3.md). Made 9 Dec 2026. It goes with Substation No. 26 in this folder (README.md).

The depot stood in the Cedar Falls yard south of Rattlesnake Lake, where the Everett branch left the main line on the west slope of Snoqualmie Pass. It was built about 1910, had a train-order operator, served passengers until 1961 and was a freight office until 1980. In 1988 a depot fan bought it from Burlington Northern, took it apart and rebuilt it as a house in south King County (the family keeps the place private). The "CEDAR FALLS" board was saved and now stands on posts beside the Palouse to Cascades Trail.

## The model
| Part | What it is | Era |
|---|---|---|
| Depot | One-storey frame depot, 44 x 22 ft, with a steep hip roof (9 in 12), wide eaves with rafter tails and one brick chimney. A band of tall windows lines the track side. Board wainscot below the sills, battened walls above | both |
| Open shelter | East end, 20 x 22 ft, under a lower and flatter hip roof (5.4 in 12) on square columns. "CEDAR FALLS" is lettered on the eave boards on the track side and the east end | ERA 1 (1910s-1930s) |
| SEATTLE sign | Seattle City Light electric sign on two poles east of the shelter: "America's best lighted city - SEATTLE - 40 miles" (put up 1912) | ERA 1 |
| Freight room | The shelter closed in with siding. Sliding freight door on the track side, a door in the east end with the "CEDAR FALLS" board above it | ERA 2 (1950s-1980) |

ERA 1 = 1915 look (default). ERA 2 = the 1973 colour slide: off-white walls, blue-grey wainscot, dark roof.

## Files
- OpenSCAD / Cedar_Falls_Depot.scad: master model, built with Stations / _common / rsw_depot.scad. SCALE 29 G (default), 48 O, 87 HO; ERA 1 or 2; PART "all" draws it assembled in colour, other PART names give the kit parts (list in the file header).
- OpenSCAD / Kit / Cedar_Falls_Depot_G.scad, _O.scad, _HO.scad: stand-alone kit files (builder copied in, no BOSL2). Remake them from the master after a change (tools: OpenSCAD / Kit / make_kit.py).
- STL / Depot / G, O, HO: one STL per kit part; ERA 1 parts plus the three ERA 2 freight-room walls (frt_*). Pieces fit a 240 mm bed.
- Notes / Cedar_Falls_Depot_Building_Instructions.md: kit guide.
- Notes / Cedar_Falls_Depot_review.jpg: OpenSCAD views, ERA 1 (top) and ERA 2 (bottom).
- Reference photos: RSW / reference / Stations / Cedar Falls / Depot (museum_records.txt and flickr_results.txt list every source).
- Blender: RSW / Blender / render_cedar_falls_depot.py and "Render Cedar Falls Depot.bat" (5 stills to RSW / Blender / Renders / Cedar Falls Depot). Own script.

## Model sizes (body 64 x 22 ft, 71 x 29 ft over the eaves, ridge 23 ft, platform 96 x 12 ft)
| | G (1:29) | O (1:48) | HO (1:87) |
|---|---|---|---|
| Body | 673 x 231 mm | 406 x 140 mm | 224 x 77 mm |
| Ridge height | 243 mm | 147 mm | 81 mm |
| Platform | 1009 x 126 mm | 610 x 76 mm | 336 x 42 mm |
| Pieces to print (ERA 1) | 29 | 19 | 14 |

## Known (from photos)
- Hip-roofed main building with a lower hip roof over the east end, "roofs at varying heights" (museum catalogue). One chimney on the main ridge.
- 1910-1915: the east end is an open shelter on light square columns, with the name on its eave board; the SEATTLE electric sign stands beyond it. Dark wainscot, light frieze above the windows.
- 1973 and late 1970s: the east end is closed in, with a door in the end wall and the name board above it. Off-white vertical boards over a blue-grey wainscot.

## Estimates (to check)
- Every size. Plan 64 x 22 ft, wall plate 11.6 ft, floor 1.3 ft, eaves 3.5 ft and both roof pitches were scaled from photos using people (about 5 ft 4 in).
- Window and door places, the chimney place, the shelter column spacing and the low rail on the town side.
- ERA 1 colours (olive-brown body, cream trim, dark brown wainscot) are a guess from b/w photos.
- The SEATTLE sign's size, its place, and its top line of lettering.
- ERA 2 freight door sizes and places.

## Sources
- Snoqualmie Valley Museum photo records (pastperfectonline): PO.094.0002 (1915, depot with the SEATTLE sign), PO.092.0031 (1910-18), PO.320.0022 (Olympian at Cedar Falls, postcard), PO.284.0082 (agent's office 1909), PO.092.0025 / PO.284.0055 (1914-15 flood). Copies in the reference folder, reference only.
- Paul Dorpat, "Seattle Now & Then: Rattlesnake Lake" (2015), early view of the station from the east: https://pauldorpat.com/2015/11/28/seattle-now-then-rattlesnake-lake/x-cedar-falls-railway-staton-web/
- Rob Ketcherside (tigerzombie), "Cedar Falls Depot, 1973" (colour slide by David C. Cook): https://www.flickr.com/photos/tigerzombie/8065725219
- brownlg34 (milwest_vistas), "CEDAR FALLS Depot__late 70s": https://www.flickr.com/photos/milwest_vistas/5762561364 ; also 15918467375 (depot and substation 1978-79).
- Craig Magnuson, Cedar Falls history: http://www.craigmagnuson.com/cdrfalls.htm
- Cascade Rail Foundation virtual tour, Cedar Falls: https://www.milwelectric.org/?p=1295
- MyNorthwest, "All Over the Map: too many names - Cedar Falls" (built 1910, sold 1988 and rebuilt as a house, sign saved): https://mynorthwest.com/2155425/all-over-the-map-too-many-names-cedar-falls/
- MPL Milwaukee Road Archives: no Cedar Falls depot item (searched 9 Dec 2026; only substation operator photo 8276).
- Google Earth (9 Dec 2026, imagery 5/2025): the site is under trees east of the Cedar River Watershed Education Center entrance; nothing shows from the air.

## Leads for exact sizes
- The rebuilt depot-house in south King County (owner prefers privacy).
- ICC valuation drawings / station plan for Cedar Falls (MPL request queue).
- UW Digital Collections "Railroad depot, Cedar Falls, ca. 1915" (imlsrailway item 48) may have a larger scan.
