# Harlowton, Montana - Milwaukee Road division point: depot (1908), freight house (1907), roundhouse (1907-08, electric bays 1916)

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-17** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-17 Harlowton station.md.

Harlowton (Wheatland County, on the Musselshell) was the Milwaukee's Musselshell Division point and, from 1915-17, the EAST end of the Rocky Mountain electrification (Harlowton - Avery); trains changed between steam and electric power here. The station complex was begun in 1907 and finished in 1908 (Japanese and Bulgarian work crews). The line was abandoned in 1980. The depot is now the Harlowton Milwaukee Depot Museum; the roundhouse (bays 9-17) and several small buildings stand in the Milwaukee Road Historic District (NRHP 88001024, 1988).

## Era chosen: about 1917 (depot as built, orange and maroon; roundhouse with the 1916 electric bays and 107 ft table)
Reason: the NRHP gives the as-built depot (24 x 165 ft) and its 1909 - mid-1930s colours, and the 1916 roundhouse enlargement for the electrics; 1917 is the first full year of electric operation. The 1944 west-end addition and remodelling, the 1930/1932 stall lengthenings and the 1947 gray scheme are not modelled.

## Sources (company first)
- Employes' Magazine (OCR text in `RSW\Processed\Magazine OCR 1913-1920`): 1916 (automatic block signals to be continuous from Harlowton west); Jun-Jul 1917 (shop foreman appointed to the Harlowton shops); Feb 1918 (Lewistown - Harlowton passenger run). Oct 1915 pp 12-14 (substations): Harlowton had none - power from Two Dot (NRHP agrees).
- MPL MilwRoad: 6635 "Harlowton, MT Shops and Roundhouse" (aerial photo; MPL believes it is US public domain - not yet viewed, the IIIF server refused it this run).
- Research Library pass (22 Dec, see below): company valuation history; Magazine 1917-1973; timetables 1943/1953. No Harlowton sheet in the 1919 Album (index checked).
- Government: **NRHP 88001024 Milwaukee Road Historic District, Harlowton (1988)** - depot (24 x 165 ft as built, rooms, siding, wainscot, roof, dormer, colour history, 1944 changes), freight house (30 x 140 ft, dock 14 ft, piers 5 ft), roundhouse (12 bays 110 ft, 90 ft table, 55 ft apron, 12 x 18 ft doors, 165 ft inner curve, 315 ft outer wall; bays 13-17 of 1916, 129 ft, table 107 ft; clerestory over 15-16; crane in 15; bays 1-8 and the shops razed early 1950s), yard master's office, steam room, tanks, water plant, storeroom.
- Web, marked: historicmt.org (Milwaukee Road Historic District; Class A depot; 1907-08 crews); harlomilwdepot.org (1908 "Standard Class A Passenger Station", museum); Montana Historic Landscape blog (photos 1985 and 2021).
- Photos (screen copies, web, modelling only): `RSW\reference\Station photos web\Harlowton\` with index.csv.

## Model (OpenSCAD) - FIRST SHAPES, about 1917
Shared builder `_common/rsw_depot.scad`, in colour. SCALE 29 G, 48 O, 87 HO. Not cut into print sections.
- `OpenSCAD/Harlowton_Depot.scad` - 24 x 165 ft frame, steep gable (pitch 0.9) on knee braces with 5 ft eaves, orange upper walls over a maroon 4 ft wainscot, maroon trim, shingle roof, north dormer with three small windows, three chimneys, platform. Interior (DEPOT_INTERIOR; DEPOT_ROOF = false to look in), ESTIMATE: waiting room (west end), agent's office, dining room ("Beanery") with counter and stools, kitchen with range, baggage room, express room with shelves.
- `OpenSCAD/Harlowton_Freight_House.scad` - 30 x 140 ft frame on 5 ft piers, gable roof carried over a 14 ft track-side dock on posts, office at the west end, freight-room interior (scale, crates).
- `OpenSCAD/Harlowton_Roundhouse.scad` - 17 stalls: 12 of 110 ft and 5 electric stalls of 129 ft (taller roof with clerestory over 15-16, crane in 15), 107 ft turntable; pits, rails, smoke jacks, bench. Switches ROOF, INTERIOR.
- Every guessed number is ESTIMATE in the file headers. Not modelled: 1944 addition, machine shop and the other east-end shop buildings, tanks, sand tower, coal dock, water plant, storeroom, yard.


## Research Library pass (22 Dec 2026)
R:\Research Library was connected later on 22 Dec; searched: annual reports 1876-1977 (text), Milwaukee Road Magazine 1913-1977 (text), the Mar 1943 and Sep 1953 public timetables, the 1919 Album index, the MRA folders (company valuation histories, "History of PCE Construction"), and the station folders.
- **Company valuation history, Montana Section 5** ("History of PCE Construction", MRA folders): the old Grass Range line ran through the site of the present roundhouse and the old Hilger line through the present location of the passenger station; in 1907 a new 6,400 ft connection with the main line was built - now the west leg of the wye. The Montana Railroad (Harlowton - Lombard) was leased to the C. M. & Puget Sound on 11 Dec 1907 and rebuilt 1909-10 (Harlowton - Moyne). Engine terminals were built at Miles City, Melstone and Harlowton.
- Magazine Sep 1917: Harlowton, the eastern terminus of the Rocky Mountain Division and the station where electric operation begins, has the usual roundhouse facilities, part of them reconstructed for the electric locomotives. Jun 1926: the telegraph operators were moved over to the passenger depot. Later years: roundhouse foremen, shop machinists (1940-1973).
- **Timetables**: Mar 1943 - the Olympian, 2 Lv/Ar entries in the equipment pages; Sep 1953 - the Olympian Hiawatha and the Columbian, 7 entries.
- No annual-report entry for the Harlowton buildings was found. Models unchanged; TDQ-1207 (colours) and 1208 (shop buildings) still open.

## Renders
Aurora job `big_f4_1222` (22 Dec): stills + Ektachrome copies to `Blender/Renders/Harlowton/`; GLBs `Blender/GLB/stations/Harlowton_Depot.glb`, `Harlowton_Depot_inside.glb`, `Harlowton_Freight_House.glb`, `Harlowton_Roundhouse.glb`; viewer pictures in `Blender/Renders/Fleet/`.

## Open questions
TDQs 1207-1208 under "Big stations" in notes\Research_Notes.md.
