# Perry, Iowa - Milwaukee Road division point: 1881 two-storey depot, 1913 30-stall roundhouse

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-19** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-19 Perry station.md.

The Milwaukee's Council Bluffs line reached Perry in 1881; its depot, finished in November 1881, was the largest on the Iowa division. Perry got the shops (1882) and became the Iowa (west) division point: a 30-stall roundhouse with shops replaced the old stone one in 1912-13. Hiawathas served Perry 1940-55, the Cities streamliners from 1955; Perry was the CTC control point from 1957. The roundhouse was gone by the mid-1970s; the depot's fate is not known (TDQ).

## Era chosen
**About 1924** (1881 depot as in the 1924 photo; the 1913 roundhouse). Reason: the one dated photo of the depot, and the roundhouse years before the 1935 fire.

## Sources (company first)
- Employes' Magazine (OCR 1913-1920): Jul 1913 (superintendent's office of the middle and western divisions set up at Perry; "when the new depot is erected at Perry"); Aug 1913 (Perry roundhouse chief clerk, car department); Aug 1913 (double track Marion - Perry); Nov 1914 (signal gang based at Perry).
- MPL MilwRoad (private - in copyright, modelling only): MRB01519 roundhouse crew at Perry with Pacific 6164 (1923/1926). No depot drawing found.
- Web (marked): The Perry News, Brent Hegstrom, 12 Oct 2019 (1881 depot, largest on the Iowa division; 1912 30-stall roundhouse in service 6 Aug 1913 with machine and blacksmith shops, power house, coal shed, 150,000-gallon tank; 1935 roundhouse fire; water tower east of the depot down 1952; 1924 depot photo; mid-1970s yard photos); Iowa DNR contaminated site 721 (roundhouse property, Perry).
- Research Library (R:, 22 Dec 2026): annual reports 1876-1977 (text), Magazine 1913-1977 (catalogue text), Mar 1943 and Sep 1953 public timetables, 1919 Album sheet list, `Stations\` folders and the unsorted magazine depot plans - see the Research Library pass below.
- Photos (screen copies, modelling only): `RSW\reference\Station photos web\Perry\` with index.csv.

## Model (OpenSCAD) - FIRST SHAPES
Shared builder `_common/rsw_depot.scad`, in colour (PAINTS). SCALE 29 G, 48 O, 87 HO. Not cut into print sections. Every guessed number is marked ESTIMATE in the file headers.
Switches: depot DEPOT_INTERIOR (default true), DEPOT_ROOF (false = look in); roundhouse ROOF, INTERIOR.
- `OpenSCAD/Perry_Depot.scad` - two-storey frame 96 x 30 ft (ESTIMATE), gable roof along the track, stick-style truss in the gables, belt between floors, three chimneys, light body (#E6E1D2, from the photo's tone), brick platform. Interior: baggage and express room (west), general waiting room, ticket office, ladies' waiting room (east); stair; upstairs superintendent, trainmaster, dispatchers, files.
- `OpenSCAD/Perry_Roundhouse.scad` - 30 brick stalls around most of the circle (10 deg), 90 ft turntable; pits, rails, smoke jacks, bench. ESTIMATE.
- Not modelled: yard tracks (renders use ESTIMATE tracks), freight house, shops, other yard buildings.

## Renders
Job `big_f2_1222` (22 Dec, rendered on Shops - aurora queue stuck): stills and Ektachrome copies to `Blender/Renders/Perry/`, GLBs `Blender/GLB/stations/Perry_Depot.glb`, `Blender/GLB/stations/Perry_Depot_inside.glb`, `Blender/GLB/stations/Perry_Roundhouse.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
Searched: annual reports 1876-1977, Milwaukee Road Magazine 1913-1977, timetables Mar 1943 / Sep 1953, 1919 Album sheet names, `R:\Research Library\RSW\Stations\` (no Perry folder), unsorted magazine depot plans (none for Perry). No depot plan or sizes found - the model stays as it is.
- AR (1886 report): "Turn Table, Perry" $2,172.96.
- AR 1912 and 1913: terminal improvements at Perry (with Savanna, Council Bluffs, Montevideo) under way 1912, practically completed 1913.
- Magazine Aug 1913: "the much talked of new round house at Perry will probably be a reality the last of August"; the new shops already used for heavy repairs (Arthur Yates).
- Magazine Jan 1916: the OLD roundhouse was started in 1881; the first 8 stalls built in the fall of 1882, then 16 stalls in all (no more added; extensions from time to time); its stone buildings, vacated when the new roundhouse "in the west part of the city" was built, were sold to a Boone contractor and cleared by early 1916. John Leaf ran the first engine into both houses.
- Magazine May 1923: sparks from a nearby foundry set fire to the roof of the depot at Perry on 7 Apr 1923.
- Magazine Nov 1935: the Perry roundhouse "is being rebuilt, following a fire which destroyed the south half, October 4th" (1935).
- AR 1941: a lime-soda water treating plant built at Perry.
- Magazine Feb 1945 and AR 1945: "The Perry depot is being remodeled" (employes moved into the Women's Club rooms meanwhile); AR 1945 lists the passenger depot at Perry as "enlarged or modernized". This answers TDQ-1213 in part: no new depot was found - the 1881 depot was kept and remodelled in 1945.
- AR 1961: division headquarters at Perry (direct dial telephone). AR 1975: new intermodal (piggyback) terminal at Perry to serve Des Moines.
- Timetables: Mar 1943 - the Midwest Hiawatha and The Arrow (Nos. 107/108); Sep 1953 - one Perry line in the equipment section. About 7 Lv/Ar entries in all.
