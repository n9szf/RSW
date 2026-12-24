# Mason City, Iowa - Milwaukee Road depot (about 1889) and roundhouse (era about 1950)

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-20** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-20 Mason City station.md.

The CM&StP reached Mason City in 1869-70 and made it the headquarters of the Iowa & Dakota Division (George W. Sanborn, 1870s), with car shops (1880) and a roundhouse; the Milwaukee's Iowa & Dakota line crossed the Chicago - Kansas City and the Minnesota lines of other roads here. The brick depot with the big arched window in its centre gable was reportedly built in 1889 and still stands next to the CP yard; it has been threatened with demolition since about 2018, and moving it has been discussed. The turntable still exists south of the depot.

## Era chosen: about 1950 (the depot as it stands, with its end canopy)
Reason: the only good photo (2014) shows the depot with the open canopy at its east end; the date of the canopy is unknown, so the later form is modelled. The 1889 as-built look (without the canopy?) is a TDQ.

## Sources (company first)
- Company: Employes' Magazine 1913-1915 (Magazine correspondent of the I. & D. Division at Mason City; roundhouse foremen; general foreman's office; lunch room manager at Mason City 1914). MPL MilwRoad: nothing for Mason City buildings (only name-index and personnel pages). Annual reports 1876-1977 and Magazine 1913-1977 searched 22 Dec - see the section below.
- Web, marked: 1883 History of Mason City (IAGenWeb: division headquarters, car shops); trainweb.org Iowa depots list (built 1889 - to confirm); towns-and-nature blog May 2021 (2014 photo by Andre Wehrle, turntable still there, 1957 aerial, 1910 yard photo, "over 70 passenger arrivals and departures a day" into the 1920s incl. the Clear Lake interurban); Globe Gazette and KIMT headlines on saving / moving the depot (articles behind a paywall).
- Photos: RSW\reference\Station photos web\Mason City\ (index.csv).

## Model (OpenSCAD) - FIRST SHAPES, SCALE 29 G / 48 O / 87 HO
- `OpenSCAD/Mason_City_Depot.scad` - main block 100 x 32 ft, hip roof; centre cross gable 26 x 38 ft with the lunette over three arched windows (drawn square), stone quoins, sill band, arch and finial; far-end wing 20 x 28 ft; open hip-roofed canopy 44 x 32 ft on posts. Interior: baggage and express room, ticket office, general waiting room under the gable, women's waiting room, lunch room / offices. Red brick #8E3B2C and buff stone from the 2014 photo. Switches DEPOT_INTERIOR, DEPOT_ROOF.
- `OpenSCAD/Mason_City_Roundhouse.scad` - 12-stall brick roundhouse, 85 ft turntable, pits, smoke jacks - ALL ESTIMATE (no photo of it found).

## Renders
Aurora job `big_f1_1222`: stills to `Blender/Renders/Mason City/`, GLBs `Mason_City_Depot.glb`, `Mason_City_Depot_inside.glb`, `Mason_City_Roundhouse.glb`, viewer pictures in `Blender/Renders/Fleet/`.

## Research Library pass (22 Dec 2026)
Searched: annual reports 1876-1977, Milwaukee Road Magazine 1913-1977 (Research Library text), Mar 1943 and Sep 1953 timetables, the Stations folders, 1919 Album sheet names, magazine-plans folder. No plan of the Mason City depot or roundhouse was found, and no company record of an 1889 depot (the year stays "reportedly", web).
- AR 1879 and 1886 (capital tables): "Depot, Round House, etc., Mason City" $3,011.07 and $10,188.32 (1870s works); "Artesian Well, Mason City" $3,713.64.
- Magazine Jan 1915: the Mason City lunch room to be repainted (listed with the Canton, North McGregor and Manilla lunch rooms) - a lunch room was in or by the depot (the model's lunch room is right).
- Magazine Apr 1927: "The passenger station at Mason City has been completely renovated, washed, painted, varnished".
- Magazine Oct 1927: a new spur track at the west end of the passenger station to park the Mason City - Chicago sleeper, so passengers can board before 9:40 p.m.
- Magazine 1916 (freight house foreman), 1928 (Mason City Shops), 1935 (car shops at Mason City), 1929 (Shell bulk oil station on Milwaukee tracks), 1923 (trainmaster's office at Mason City).
- Timetables: Mason City in 4 Ar/Lv lines of the Mar 1943 equipment pages (with the Sioux, the Marquette) and 1 in Sep 1953.
- Model: unchanged.

## Compared with photographs, 23 Dec 2026
Ritzman photographs (Lake States Railway Historical Association, CMStP&P Structures): the general shape agrees; not measured, small details not checked. Model not changed.
