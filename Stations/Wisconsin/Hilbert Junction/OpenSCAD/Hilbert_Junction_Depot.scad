// =====================================================================
//  MILWAUKEE ROAD - HILBERT JCT., WIS. PASSENGER DEPOT (1910)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 71, drawing B-697, Bridge and
//   Building Dept., Chicago, June 30 1910.
//  KNOWN (from the sheet): 93 x 24 ft frame depot, lap siding with paneled wainscot and
//   trim boards, stained shingles; steep hip roof over the passenger end (general waiting
//   room 19 ft 6 x 23, smoking room 17 ft 6 x 11 ft 3, office 17 ft 6 x 11 ft 3 with a bay
//   to the track, conductors' room), lower hip roof over the baggage room 16 ft 9 x 19 and
//   freight room 36 ft 9 x 23; wide eaves on knee braces.
//  ESTIMATE: eave 11.6, passenger ridge 26.9, freight ridge 21.5 ft above grade (scaled;
//   section gives about 10 ft 9 inside), window sizes and spacing, floor 1.5 ft; colours
//   are the RSW default (light gray body, dark gray trim, dark roof) - no colour evidence.
//  18 Dec 2026: roofs merged - freight ridge runs into the passenger roof (no hip at the
//   junction), per sheet 71 and the Aug 2026 Google Street View. Heights checked against the
//   sheet (eave ~12, passenger ridge ~27, freight ridge ~21.5 ft) - unchanged. Colours kept (Tom).
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
WAIN  = 2.2;
L = 93;

BLKS  = [[0, 37, 0, 24, 14.66, 1.02, 0, 3.0, 0], [37, 56, 0, 24, 13.58, 0.66, 0, 3.0, 0]];
PAVS  = [];
WINS  = [[6.5, 1, 2.8, 5.5, 4.2], [14.5, 1, 2.8, 5.5, 4.2], [39.2, 1, 2.8, 5.5, 4.2, 1], [61.0, 1, 4.5, 1.5, 8.0, 1], [72.7, 1, 2.8, 5.5, 4.2, 1], [6, 0, 2.8, 5.5, 4.2], [14, 0, 2.8, 5.5, 4.2], [26, 0, 2.8, 5.5, 4.2], [33, 0, 2.8, 5.5, 4.2], [55, 0, 4.5, 1.5, 8.0, 1], [78, 0, 4.5, 1.5, 8.0, 1], [4, 2, 2.8, 5.5, 4.2], [19.5, 2, 2.8, 5.5, 4.2], [12, 3, 4.5, 1.5, 8.0, 1]];
DOORS = [[21.5, 1, 2.8, 7.0, 0], [47.2, 1, 4.5, 7.5, 1, 1], [83.6, 1, 5.5, 7.5, 1, 1], [11.5, 2, 3.0, 7.0, 0], [66, 0, 5.5, 7.5, 2, 1]];
BAYS  = [[31, 1, 10.5, 2.5]];
CHIMS = [[20.3, 12, 30.5]];
POSTS = [];   // [x, y, height] free-standing posts under roofs
ROOFS = [];   // [x0, len, y0, wid, plate, rise, kind, ov] open shelter roofs (no walls)

module shelter(r) {
    roof(r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]);
    paint("trim") for (y = [r[2] + 0.5, r[2] + r[3] - 1.3]) fbox(r[0], y, r[4] - r[7] * r[5] - 1.6, r[1], 0.8, 1.0);   // beams
}
module post(p) {
    paint("foundation") fbox(p[0] - 0.9, p[1] - 0.9, 0, 1.8, 1.8, 1.0);
    paint("trim") { fbox(p[0] - 0.5, p[1] - 0.5, 1.0, 1.0, 1.0, p[2] - 1.4); fbox(p[0] - 0.7, p[1] - 0.7, p[2] - 0.4, 1.4, 1.4, 0.4); }
}
// Merged roofs (18 Dec 2026, Tom; sheet 71 track side elevation + Aug 2026 Street View): the freight
// roof has a hip only at its far end. At the passenger end its ridge runs on into the steep passenger
// roof and dies into its slope (a valley), instead of ending in its own hip. This piece carries the
// freight roof (eave 11.6, ridge 21.5, same pitch) from inside the passenger roof to where the freight
// hip reaches full ridge height; the part inside the passenger roof is hidden by it.
module merged_roof() {
    b = BLKS[1];
    eave = b[4] - b[7] * b[5];
    if (DEPOT_ROOF) paint("roof") roof_solid(18.5, b[0] - b[7] + (b[3] + 2 * b[7]) / 2 - 18.5, b[2] - b[7], b[3] + 2 * b[7], eave, b[5], 1);
}
// ---- Interior from the sheet 71 floor plan (18 Dec 2026) ------------------------------------
// Rooms and partitions as drawn on the plan (scaled, x from the waiting room end, y = 0 town side):
//  general waiting room 19 ft 6 x 23 (x 0-19.4); smoking room 17 ft 6 x 11 ft 3 (town side) and office
//  17 ft 6 x 11 ft 3 (track side, with the bay) side by side (x 19.4-37); conductors' room in the office's
//  track-side corner by the bay; baggage room 16 ft 9 x 19 with a raised platform on its freight-room side
//  and a passage along the town wall; freight room 36 ft 9 x 23 (x 54.7-93). Stoves in the smoking room and
//  office as drawn. ESTIMATE: doorway places where the print is unclear, the office-to-baggage door, the
//  raised platform height, and all furniture (benches, desk, safe, scale, cart, crates).
// The builder's generic layout is switched off with one empty room ([0, 37, 6]).
ROOMS = [[0, 37, 6]];
function hi_at(x) = (x < 37 ? BLKS[0][4] : BLKS[1][4]) - FLOOR - 0.4;     // partition height (to the ceiling)
module part_x(x, y1, y2, gaps = []) paint("stucco") {                     // partition across the building at x
    E = concat([[y1, y1]], [for (g = gaps) [g[0] - g[1] / 2, g[0] + g[1] / 2]], [[y2, y2]]);
    for (i = [0 : len(E) - 2]) if (E[i + 1][0] > E[i][1]) fbox(x - 0.2, E[i][1], FLOOR, 0.4, E[i + 1][0] - E[i][1], hi_at(x));
    for (g = gaps) fbox(x - 0.2, g[0] - g[1] / 2, FLOOR + 7.3, 0.4, g[1], hi_at(x) - 7.3);   // header over each doorway
}
module part_y(y, x1, x2, gaps = []) paint("stucco") {                     // partition along the building at y
    E = concat([[x1, x1]], [for (g = gaps) [g[0] - g[1] / 2, g[0] + g[1] / 2]], [[x2, x2]]);
    for (i = [0 : len(E) - 2]) if (E[i + 1][0] > E[i][1]) fbox(E[i][1], y - 0.2, FLOOR, E[i + 1][0] - E[i][1], 0.4, hi_at(x1));
    for (g = gaps) fbox(g[0] - g[1] / 2, y - 0.2, FLOOR + 7.3, g[1], 0.4, hi_at(x1) - 7.3);
}
module stove(x, y) paint("trim") { fbox(x - 1, y - 1, FLOOR, 2, 2, 3.2); fbox(x - 0.3, y - 0.3, FLOOR + 3.2, 0.6, 0.6, 5); }
module hilbert_interior() if (DEPOT_INTERIOR) {
    W = WALL;
    // partitions
    part_x(19.4, W, 24 - W, [[8, 3], [15, 3]]);                 // waiting room | smoking room and office
    part_y(11.6, 19.6, 37 - W);                                 // smoking room | office
    part_x(25.1, 18.2, 24 - W, [[20.5, 2.6]]);                  // conductors' room | office
    part_y(18.2, 19.6, 25.1);
    part_y(4.2, 37 + W, 51.9, [[44, 4]]);                       // passage along the town wall | baggage room
    part_x(54.7, W, 24 - W, [[12, 6]]);                         // baggage room | freight room (sliding door)
    // general waiting room: benches round the walls and back to back in the middle
    bench(1.5, W, 16, 0); bench(1.5, 24 - W - 1.5, 16, 1);
    bench(4, 10.5, 11, 0); bench(4, 12, 11, 1);
    // smoking room: benches on the town wall and the end wall by the baggage room, stove as drawn
    bench(20.5, W, 12, 0);
    stove(34.6, 6.8);
    // office: agent's desk at the bay, chair, safe, ticket case, stove as drawn
    paint("doors") { fbox(28.5, 24 - W - 2.4, FLOOR, 5, 2.4, 2.6); fbox(30.2, 24 - W - 4.6, FLOOR, 1.5, 1.5, 1.6);
                     fbox(25.6, 12.1, FLOOR, 4, 1.2, 6.5); }
    paint("trim") fbox(26, 15.5, FLOOR, 2.2, 2.2, 3.2);
    stove(34.6, 16.3);
    // conductors' room: small table and bench
    paint("doors") { fbox(20.2, 21.2, FLOOR, 3, 1.8, 2.5); fbox(20.2, 19, FLOOR, 3, 1.2, 1.4); }
    // baggage room: raised platform along the freight-room side, scale, baggage cart
    paint("doors") fbox(51.9, 4.4, FLOOR, 2.6, 24 - W - 4.4, 1.2);
    paint("trim") { fbox(39, 6, FLOOR, 4, 5, 0.3); fbox(39, 6, FLOOR, 0.4, 0.4, 4.5); }
    paint("doors") { fbox(43, 17, FLOOR + 1, 7, 3, 0.4); fbox(43, 17, FLOOR, 0.4, 3, 1); }
    // freight room: platform scale and crates
    paint("trim") { fbox(57, 9.5, FLOOR, 5, 6, 0.3); fbox(57, 9.5, FLOOR, 0.4, 0.4, 4.5); }
    paint("doors") for (i = [0 : 6]) fbox(64 + i * 4, W + 0.4 + (i % 2) * 1.5, FLOOR, 3, 2.5, 2 + (i % 3) * 0.8);
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    difference() {
        depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 105, 12, 0.5], rooms = ROOMS);
        if (DEPOT_INTERIOR) fbox(36, 13.5, FLOOR, 2, 3, 7);    // doorway office -> baggage room through the block wall (ESTIMATE)
    }
    hilbert_interior();
    merged_roof();
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
