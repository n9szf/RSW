# Beaver Dam, WI - Milwaukee Road depot

**HAND-BUILT** first shape on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-19 by the nightly buildings task (evening run); listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Rev 2, 23 December 2026
**Evidence: from photographs, checked against the 1919 ICC pictures.** The first version was a guessed 80 x 30 ft box.
- Shape: elbow plan. Main block about 53 x 26 ft with a steep tiled gable roof and two street-side gables; hip-roofed baggage wing about 44 x 18 ft, turned about 35 degrees along the curved track. The National Register form describes the same plan.
- Sizes: from the satellite view, +/- 2 ft. Heights: from the photographs, +/- 1 ft (eaves about 10.8 ft, ridge about 24.5 ft).
- Colours: from the 2023 street picture.
- Still ESTIMATE: room lengths, wing openings on the track side. Arched window heads drawn square; the agent's bay runs to the ground, though it really hangs on brackets.
- Photos: reference / Station photos web / Beaver Dam (4).
- The first version is kept as Notes / Beaver_Dam_Depot_rev1.scad.

## Built
1900 (NRHP; Wisconsin AHI gives 1882, probably the year the downtown 'Frying Pan' spur was built). Plan: Frost & Granger, Chicago (architects) - individual design, Late Victorian. Modelled as built.

## Still standing?
yes - 127 S Spring St, Beaver Dam; Beaver Dam Area Chamber of Commerce

## What is known
- Size: main block about 53 x 26 ft, wing about 44 x 18 ft (scaled); storeys 1; roofs gable and hip, red tile (bracketed barge boards in the gables; more elaborate roofline on the street side); material brick.
- Colour: red brick, stone sills.
- Changes: Round-arched blind recesses with keystone motifs and segmental-arch windows on stone sills (AHI). Separate freight house nearby survives as a real-estate office. Later Dodge County Historical Museum, now Beaver Dam Area Chamber of Commerce; Milwaukee Road caboose 992195 displayed outside. Spur abandoned early 1990s. NRHP 1981, additional documentation 2013.
- Interior found: unknown; now Chamber of Commerce offices
- MPL drawings are private (in copyright) - modelling only.

## History
The Milwaukee Road's line reached Beaver Dam in 1856 but passed the northwest edge of town. In 1882 the railroad built a spur of under two miles from Beaver Dam Junction on the main line into downtown, ending in a loop locals called the 'Frying Pan'. About 1900 the Chicago architects Frost & Granger designed a red brick passenger depot on the spur at South Spring Street, with bracketed barge boards in the gables, round-arched blind recesses and segmental-arch windows. A separate freight house stood nearby. Passenger service ended and the spur was abandoned in the early 1990s. The depot served as the Dodge County Historical Museum and is now home to the Beaver Dam Area Chamber of Commerce, with a Milwaukee Road caboose out front. It was listed on the National Register in 1981.

Town: Beaver Dam was first settled in 1841 and named for an old beaver dam on a stream flowing into the Beaver Dam River; the Milwaukee railroad arrived in 1856, the year it became a city. (Wikipedia, Beaver Dam, Wisconsin https://en.wikipedia.org/wiki/Beaver_Dam,_Wisconsin)

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): main block: waiting room 0-34 ft, agent / ticket office 34-53 ft; wing: smoking room, toilets, baggage (order from the National Register form).
Benches, stove, ticket counter and case, agent's desk, safe, freight scale, crates, baggage cart from the shared builder.

## ESTIMATE
see Rev 2 above.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 7508 Beaver Dam, Wisconsin Depot (1919 ICC valuation photo, public domain US)
- NRHP 81000039 Chicago, Milwaukee and St. Paul Railway Company Passenger Depot https://npgallery.nps.gov/AssetDetail/NRIS/81000039
- Wisconsin Historical Society AHI 15123 https://wisconsinhistory.org/Records/Property/HI15123
- Wikipedia, Beaver Dam station https://en.wikipedia.org/wiki/Beaver_Dam_station (web)
- FRRandP blog, The Milwaukee Road 'Frying Pan' in Beaver Dam, 2023-01 https://www.frrandp.com/2023/01/frying-pan.html (web)
- towns-and-nature blog 2024-04 https://towns-and-nature.blogspot.com/2024/04/beaver-dam-wi-milwaukee-depot-and.html (web)
- Wikipedia, Beaver Dam, Wisconsin https://en.wikipedia.org/wiki/Beaver_Dam,_Wisconsin

## MPL items
- MPL MilwRoad 7508 Beaver Dam, Wisconsin Depot (1919, ICC valuation photo)

## More photos (links)
- ICC valuation photo of the depot (1919; public domain (US) per MPL): https://content.mpl.org/digital/collection/MilwRoad/id/7508
- AHI survey photos (5) (1974 survey and later; Wisconsin Historical Society): https://wisconsinhistory.org/Records/Property/HI15123
- Street View screenshots, map, freight house; Facebook photo by Larry Kraemer (2019-2024; various): https://towns-and-nature.blogspot.com/2024/04/beaver-dam-wi-milwaukee-depot-and.html
- Postcards of the depot 1908 and 1916, Sanborn 1914 (1908-1916; various): https://www.frrandp.com/2023/01/frying-pan.html

## Historical society
Dodge County Historical Society (museum in the Williams Free Library building, 105 Park Ave, Beaver Dam) (https://www.dodgecountyhistory.com/). Contact: dchs1938@gmail.com. Status: see notes/Buildings/Historical society contacts.csv.

## Files
- OpenSCAD / Beaver_Dam_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections.
- Notes / Book page - Beaver Dam.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1219e (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Beaver_Dam_Depot.glb, viewer picture Blender / Renders / Fleet / Beaver_Dam_Depot.png).

## Open question
Room sizes: the NRHP form gives the plan shape and room order but no dimensions.
