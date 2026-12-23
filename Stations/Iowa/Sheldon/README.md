# Sheldon, IA - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (afternoon 50-building test run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from company plans.**
- The 1906-07 drawings (MPL MilwRoad 8452-8456, album sheet 57 = 6230) were read: a union depot in the angle of the two railroads. 40 x 40 ft waiting room block with the office and two bays at its outer corner, a 48 x 28 ft wing along the C.M.& St.P. and a 40 x 28 ft wing along the C.St.P.M.& O. The first model was a plain 90 x 28 ft box.
- Every wall length, opening and room is stated on the drawings: general waiting room, ladies' waiting room, smoking room, two baggage rooms with scales, toilets, boiler, coal, and a cell room. Brick veneer, cement sills, diamond-paned upper sash, tile roof.
- Postcards of about 1910 and one captioned 1980 (Bing image search, links not kept) agree with the shape.
- The set also has the 1887 depot with its corner tower (MPL 8451), burned in 1906; not modelled.
- ESTIMATE: colours of brick, stone and tile; heights scaled from the elevations.
- Seen from the track the left-hand end is X = 0 in the file. The version before is kept as Notes / Sheldon_Depot_rev1.scad. New viewer picture: Processed, station_pictures_iowa4_2026-12-23.py.

## Built
1907 (MPL drawings dated 1906 for a replacement union depot after the 1887 depot burned in 1906). Plan: Bridge and Building Dept., C.M.&St.P. Ry., 1906, a union depot shared with the Chicago, St. Paul, Minneapolis & Omaha Ry. (MPL A7929, A8413). Modelled as built.

## Still standing?
unknown - site given by MPL as now 1200 2nd Ave, Sheldon

## What is known
- Size: 88 ft along the C.M.& St.P. and 80 ft along the C.St.P.M.& O., L-shaped (drawings); one storey; tile hip roof; brick veneer.
- Colour: unknown; red brick, buff cement and red tile assumed.
- Changes: The first union depot (1887) was altered with additions and burned in 1906. The replacement was built 1907 with a brick platform. Baggagemen were cut in 1930 under Milwaukee retrenchment.
- Interior found: all rooms, from the plan.
- MPL drawings are private (in copyright) - modelling only.

## History
Sheldon began in 1873 when the Sioux City & St. Paul Railroad (later the Omaha Road) built through, and it was named for railroad promoter Israel Sheldon. The Chicago, Milwaukee & St. Paul crossed it in 1878, making the town a junction. The two roads shared a union depot at the junction, built in 1887 and later enlarged. It burned in 1906. The Milwaukee's Bridge and Building Department drew a new passenger station that year, with a foundation plan, elevations, a truss plan and a brick platform, and the new union depot went up about 1907 at what is now 1200 2nd Avenue. Postcards of the union depot were mailed around 1910. In 1930 the Milwaukee's cutbacks cost two baggagemen at the depot their jobs. What happened to the building later has not been confirmed.

Town: Sheldon was founded in 1873 with the Sioux City & St. Paul Railroad and named for railroad promoter Israel Sheldon. (Wikipedia, Sheldon, Iowa - https://en.wikipedia.org/wiki/Sheldon,_Iowa)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms from the plan.
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 8457 Sheldon, IA Depot Drawings (1887-1907)
- MPL MilwRoad 8451 Alteration to Sheldon Depot (1887 depot, additions)
- MPL MilwRoad 8452 1200 2nd Ave - foundation and general plan (1906, A7929)
- MPL MilwRoad 8453 Elevations (1906, A8413)
- MPL MilwRoad 8454 Truss Plan; 8455 Details and Sections; 8456 Plan of Brick Platform; 6230 Passenger Depot and Sheldon, IA
- IAGenWeb Sheldon Sun 1930 item (web) - https://iagenweb.org/iowaoldpress/SB/SheldonIowa/pg2.html
- eBay postcard 'Sheldon Iowa View of Union Depot used 1910' (web) - https://www.ebay.de/itm/154323946746
- Wikipedia, Sheldon, Iowa (web) - https://en.wikipedia.org/wiki/Sheldon,_IA

## MPL items
- MPL MilwRoad 8457 Sheldon, IA Depot Drawings (1887-1907)
- MPL MilwRoad 8451 Alteration to Sheldon Depot (1887)
- MPL MilwRoad 8452 1200 2nd Ave (1906)
- MPL MilwRoad 8453 Elevations (1906)
- MPL MilwRoad 8454 Truss Plan
- MPL MilwRoad 8455 Details and Sections
- MPL MilwRoad 8456 Plan of Brick Platform
- MPL MilwRoad 6230 Passenger Depot and Sheldon, IA

## Photos (not downloaded - links only)
- Postcard, view of union depot (postmarked 1910; public domain (pre-1929), sale listing): https://www.ebay.de/itm/154323946746

## Historical society
Sheldon Prairie Museum (Prairie Queen Museum) (https://sheldoniowa.gov/pages/museum). Contact: phone only. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Sheldon_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Sheldon.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219pm (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Sheldon_Depot.glb, viewer picture Blender / Renders / Fleet / Sheldon_Depot.png).

## Open question
Whether it still stands at 1200 2nd Ave (a postcard is captioned 1980).
