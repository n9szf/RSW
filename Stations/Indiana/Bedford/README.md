# Bedford, IN - Milwaukee Road depot (1899 (Indiana Landmarks))

**Evidence: photographs, and the size given by the building movers (27 x 132 ft); heights by eye.**

**HAND-BUILT** on the shared builder (Stations / _common / rsw_depot.scad), made 2026-12-15 by the nightly buildings task; listed in CUSTOM in _common / generator / make_depots.py so the generator never overwrites it.

## Redrawn 23 Dec 2026
Rev 2: redrawn. The old model was 28 x 70 ft with a plain hip roof; the real depot is 27 x 132 ft (Wolfe House & Building Movers, 2016).
Photographs (looked at on the web, not copied): two of the track side and end before the move (abandonedrails.com, Bedford to Seymour), the restored depot (Indiana Landmarks 2017; City of Bedford), Ritzman 1971 (Lake States Railway Historical Association).
- They show: rock-faced limestone, red tile roof with flared eaves and hipped ends, a tall stone gable with a finial over the middle on both long sides, two small dormers with carved stone gables on the track side and one on each end, deep eaves on brackets, sixteen doors and windows along the track side with a wide double door at the right-hand end. No bay and no chimney show, so the old model's were taken out.
- The places of the doors and windows along the track side were worked out from a photograph and the 132 ft length, about 1 ft either way.
- ESTIMATE: heights and roof slope (from door sizes), the town side (drawn like the track side), rooms.
- Colour: as restored (olive-brown trim and doors); earlier trim colours not known.
- Where older notes below differ, this section is right. The model before this one: Notes / Bedford_Depot_rev1.scad. Uses _common / depot_gables.scad (new).

## Built
1899 (Indiana Landmarks).

## Still standing?
yes - moved 2016 to 14th and J Sts, welcome center and museum

## History
Bedford's limestone depot was built in 1899 by the Southern Indiana Railway, which the Milwaukee Road later took over as part of its line to Terre Haute and the Indiana coal and stone country. Fittingly for the limestone capital, the depot was faced in carved Indiana limestone. It stood just east of the crossing with the Monon on J Street. After the trains left it stood empty for about fifteen years. In May 2016 the city moved it four blocks south and turned it a quarter turn, then restored it, keeping the original windows, hardware and beadboard ceilings. It reopened in October 2019 as a welcome center, museum and trailhead for the Limestone Trail. The model was redrawn from photographs in December 2026 at the real size, 27 by 132 feet; its heights, rooms and town side are estimates.

Town: Bedford was laid out in 1825 as the seat of Lawrence County and became the centre of Indiana's limestone industry.

## Interior
DEPOT_INTERIOR = true (default); DEPOT_ROOF = false takes the roof off. Rooms (ESTIMATE): baggage 0-24 ft, waiting room 24-58, office 58-74, waiting room 74-108, express 108-132.

## Sources
Company documents first, then government records, then web (marked).
- MPL MilwRoad 8043, 8055 (trains at the Bedford depot)
- Indiana Landmarks (2017)
- Indiana Public Media (30 Oct 2019)
- towns-and-nature.blogspot.com - Bedford (2016)
- Wikipedia - Bedford, Indiana

## Historical society
Lawrence County Historical & Genealogical Society (Lawrence County Museum of History) - https://lawrencecountyhistory.org - emailed 2026-12-15

## Files
- OpenSCAD / Bedford_Depot.scad: SCALE 29 = G, 48 = O, 87 = HO. Not cut into print sections. Colours via PAINTS.
- Notes / Book page - Bedford.md, Notes / Story.json (viewer)
- Renders and GLB: aurora job nightly_buildings_1215 (Blender / Renders / Stations / Nightly, Blender / GLB / stations / Bedford_Depot.glb, viewer picture Blender / Renders / Fleet / Bedford_Depot.png).

## Estimates in the model
Heights and roof slope, the town side, rooms, trim colour before the restoration.

## Open question
None that hold up the model.
