// =====================================================================
//  MILWAUKEE ROAD - PLYMOUTH, WIS. PASSENGER DEPOT (1911, built 1912)
//  Rib Side Works.  HAND-BUILT from the album sheet - not cut into print sections.
//  Not in the generator (do not let make_depots.py overwrite it).
//  First shape 10 Dec 2026; rev 2, 20 Dec 2026: heights from the written ceiling height,
//   windows, doors and bay re-measured off the track-side elevation, rooms from the floor plan.
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 75, drawing B-946, Bridge and
//   Building Dept., Chicago, Oct 13 1911.
//  STILL STANDING (web, latest photo 13 Mar 2021): owned by Wisconsin & Southern, next to
//   the 1912 C&NW depot (restaurant).  No colour evidence found.
//  KNOWN (from the sheet): 75'0" x 24 ft frame depot, shingle hip roof with knee braces,
//   lap siding with a belt; written ceiling 12'3 3/4" above the floor (section).  Rooms
//   from the baggage end: baggage 17'6" x 23, coal bin, smoking room 16 x 23,
//   ticket office 11 ft with a bay to the track (doors either side of it), passage and
//   women's / men's toilets on the town side, main waiting room 27 x 23.  Eave on posts
//   beyond the waiting-room end.
//  SCALED off the elevation (1/8 in = 1 ft drawing): floor 1.1, belt 3.5, ridge 19.2,
//   chimney top 21.0 ft above grade; windows 3.9 to 10.3 ft; overhang about 4 ft.
//  ESTIMATE: roof pitch (from ridge and plate, about 5.8 in 12), post size and spacing,
//   town-side and end window sizes, platform, interior fittings, colours (RSW default
//   light gray body, dark gray trim - no colour evidence).
//  NOTE: the written ceiling (plate 13.4 ft above grade) puts the eave edge about 1 ft
//   higher than the elevation scales; the written figure is used.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT (baggage) end of the track-side elevation as drawn; the model
//  is mirrored so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.1;
WAIN  = 2.4;     // belt 3.5 ft above grade
L = 75;
PLATE = FLOOR + 12.3;   // written 12'3 3/4" floor to ceiling
RISE  = 0.48;
OV    = 4.0;

BLKS  = [[0, 75, 0, 24, PLATE, RISE, 0, OV, 0]];
PAVS  = [];
//        [x, side, w, h, sill]   sills and heads above grade
WINS  = [[17.1, 1, 2.0, 3.0, 7.1],                                   // baggage room, high
         [25.5, 1, 2.8, 6.4, 3.9], [59.6, 1, 2.8, 6.4, 3.9], [68.5, 1, 2.8, 6.4, 3.9],
         [65.5, 0, 2.8, 6.4, 3.9], [57.2, 0, 2.8, 6.4, 3.9], [48.5, 0, 2.8, 6.4, 3.9],
         [41.0, 0, 3.5, 2.0, 7.5],                                   // toilets, high
         [30.6, 0, 2.8, 6.4, 3.9], [23.9, 0, 2.8, 6.4, 3.9],
         [8, 3, 2.8, 6.4, 3.9], [16, 3, 2.8, 6.4, 3.9],             // waiting-room end
         [12, 2, 4.0, 1.5, 7.5]];                                    // baggage end, louvred
DOORS = [[9.8, 1, 7.0, 8.0, 1], [33.6, 1, 3.0, 7.5, 0], [51.0, 1, 3.0, 7.5, 0]];
BAYS  = [[42.2, 1, 15, 3]];   // drawn below (bays = [] to the builder) so the bay walls stop under the eave
CHIMS = [[17, 12, 21.0]];
POSTS = [[76.8, 2.5, 11.4], [76.8, 21.5, 11.4]];   // [x, y, height] posts under the waiting-room-end eave
ROOMS = [[0, 17.5, 2], [17.5, 3, 6], [20.5, 16, 0], [36.5, 11, 1], [47.5, 27.5, 0]];   // baggage, coal, smoking, office, waiting

module post(p) {
    paint("foundation") fbox(p[0] - 0.9, p[1] - 0.9, 0, 1.8, 1.8, 1.0);
    paint("trim") { fbox(p[0] - 0.5, p[1] - 0.5, 1.0, 1.0, 1.0, p[2] - 1.4); fbox(p[0] - 0.7, p[1] - 0.7, p[2] - 0.4, 1.4, 1.4, 0.4); }
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = [], chims = CHIMS, plat = [-6, 90, 12, 0.5], rooms = ROOMS);
    for (p = POSTS) post(p);
    // bay walls stop at the soffit over the bay face (the builder runs them to the plate, through a 4 ft eave)
    for (o = BAYS) bay(BLKS[0], o[0], o[1], o[2], o[3], PLATE - o[3] * RISE - 0.2, 0);
}
