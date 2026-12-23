# Miles City, Montana - Milwaukee Road division point: passenger station (1908) and roundhouse (first shape)

**HAND-BUILT** - not made by the generator; do not add it to stations.py without adding it to CUSTOM.
Big-station thread **ST-16** (big-station batch, started 22 Dec 2026). Handoff: claude/Handoff - ST-16 Miles City station.md.

The Milwaukee reached Miles City (Custer County, on the Yellowstone) in 1907 and made it the division point for eastern Montana, with division offices, machine shops and a roundhouse northeast of Main Street. The brick passenger station of 1908 stands at 421 N. 10th St.; it was given to the city in 1955 and later housed a college (MPL catalogue). Some shop buildings also remain.

## Era chosen: 1908 as built
Reason: the company plan and elevations (Album sheet 89, "built in 1908") give the whole layout; nothing later is documented yet.

## Sources (company first)
- **Album of Depot Plans sheet 89** (MPL 6260, private - in copyright, MODELLING ONLY): track and town side and end elevations, floor plan: passenger building 136 x 32 ft (general waiting room 34 ft, lobby 24 ft, smoking room 34 ft 4 in, lunch room 26 ft 8 in x 31 ft 6 in with kitchen and pantry, 43 ft 8 in in all), agent's office 11 ft 4 in x 21 ft 8 in, vestibule, open pavilion 24 ft, baggage and express building 62 x 24 ft; hip roofs, slate with tile ridges, pedimented porticos on the lobby.
- MPL 7670 Miles City passenger depot drawings (B384-B392, B435-B456, B475-B477; not seen): brick, about 1909, architect J. A. Lindstrand; city donation 1955; college; stands.
- Employes' Magazine 1913-1920 OCR: "Miles City Shops" notes every year (machinists, boilermakers, erecting shop), Musselshell Division offices, freight office, hospital.
- Research Library pass (22 Dec, see below): the same plan reprinted in The Milwaukee Railroader with the Jan-Feb 1959 Magazine article; annual reports 1942, 1943, 1947; Magazine 1920-1957; 1908 state report; company valuation history.
- Web, marked: Montana Historic Landscape "Miles City as a Two-Railroad Town" (2014; 1907 arrival, division point, shops, Milwaukee Park, photos).
- Photos (screen copy, web, modelling only): `RSW\reference\Station photos web\Miles City\` with index.csv.

## Model (OpenSCAD) - FIRST SHAPES, 1908
Shared builder `_common/rsw_depot.scad`, in colour. SCALE 29 G, 48 O, 87 HO. Not cut into print sections.
- `OpenSCAD/Miles_City_Depot.scad` - layout from sheet 89: 136 x 32 ft brick passenger building with the agent's office projection on the track side and the vestibule on the town side, tall hip roof over the waiting room and lobby, lower hip over smoking and lunch rooms, pedimented porticos with columns, 24 ft open pavilion, 62 x 24 ft baggage and express building; dark red-brown brick (2013 photo), cream trim, slate-gray roof. Interior (DEPOT_INTERIOR; DEPOT_ROOF = false): general waiting room, lobby, smoking room (benches, stoves), agent's office (desk, counter), lunch room with an oval counter and 18 stools, kitchen and pantry (range), baggage and express rooms (scale, crates, carts).
- `OpenSCAD/Miles_City_Roundhouse.scad` - REV 2: 19-stall roundhouse (1908 state report; was 16), 110 ft stalls, 90 ft table - plan and sizes ESTIMATE. Switches ROOF, INTERIOR.
- Not modelled: machine shop and the other shop buildings, yard, freight house.


## Research Library pass (22 Dec 2026)
R:\Research Library was connected later on 22 Dec; searched: annual reports 1876-1977 (text), Milwaukee Road Magazine 1913-1977 (text), the Mar 1943 and Sep 1953 public timetables, the 1919 Album index, the MRA folders (company valuation histories, "History of PCE Construction"), and the station folders.
- **Plan confirmed**: The Milwaukee Railroader reprints the sheet-89 elevations and floor plan ("Built in 1908") next to the Magazine article; it reads clearly: general waiting room 29'8" x 33'6", agent's office 11'4" x 21'8", smoking room 20'10" x 29'0", lunch room 26'8" x 37'6" with a long counter and stools, pantry and kitchen, segments 34 + 24 + 34'4" + 43'6" = 136 ft, pavilion 24 ft, baggage and express building 62 x 24 ft; walls "brick and stone", slate roofs with tile ridges. A vestibule between two toilet rooms projects on the town side - **added in rev 2 of the depot**. Copy kept in `Research Library\RSW\Stations\Montana\Miles City\Magazine plans (private - in copyright)\` (modelling only).
- **Milwaukee Road Magazine Jan-Feb 1959 pp 2-3, "The 'Cow Town' Depot Is a College Campus Now"**: the old depot was deeded to the city when the railroad facilities moved to another location; about 1957 Custer County High School and Junior College leased it for 10 years at one dollar; the 40-year-old building was sound and had been modernized; ticket office and lobby became offices, the former office space a classroom and supply room, the employes' Service Club dining space a student lounge and snack bar; a partition turned the waiting room into classrooms; later the baggage and express annex became classrooms; cost under $10,000.
- Magazine Jan 1954: the National Guard tank unit met in "the old Milwaukee Road depot", shared with the trainmaster and assistant superintendent's offices and other tenants of the city. Dec 1920: new smokestacks on the shop power plant. Jun 1957: new yard office.
- **AR 1942**: track scale replaced (50 ft, 150 tons). **AR 1943**: terminal facilities enlarged - 150-ton skip-hoist coaling station, two sand towers, two cinder pits, new station platforms, extensive track changes. **AR 1947**: one-storey frame addition to the warehouse.
- **Montana Bureau of Agriculture, 11th biennial report (1908)** (MRA folders): "The railroad shops consist of three large buildings and a 19-stall round house, involving a cost of more than $100,000"; 300 men. **Company valuation history**: engine terminals at Miles City, Melstone and Harlowton, "quite extensive shops" at Miles City; Musselshell Division offices at Miles City.
- **Timetables**: Sep 1953 - Olympian Hiawatha and Columbian, 2 Lv/Ar entries in the equipment pages; Mar 1943 - Miles City in the station index (the OCR did not catch its equipment lines).
- Model: **depot rev 2** (town-side vestibule and toilet rooms) and **roundhouse rev 2 (19 stalls)**. TDQ-1204 partly answered (the plan is confirmed; the MPL 7670 sheets would only add details); TDQ-1205 answered for the stall count (layout still ESTIMATE).

## Renders
Aurora job `big_f4_1222` (22 Dec): stills + Ektachrome copies to `Blender/Renders/Miles City/`; GLBs `Miles_City_Depot.glb`, `Miles_City_Depot_inside.glb`, `Miles_City_Roundhouse.glb`; viewer pictures in `Blender/Renders/Fleet/`.

## Open questions
TDQs 1204-1205 under "Big stations" in notes\Research_Notes.md.
