// =====================================================================
//  MILWAUKEE ROAD - MOSINEE, WIS. PASSENGER STATION (1915)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 88, Engineering Dept., Chicago,
//   Dec 17 1915 (built 1915).
//  KNOWN (from the sheet): 82 ft 4 x 24 ft stucco station: freight and baggage room 35 x
//   22 under a flat tar and gravel roof (left on the track side), passenger part 47 ft 4
//   under a steep wood-shingle hip roof - smoking room 11 ft 6 x 22 ft 6, ticket office 10
//   x 16 with operator's table in a projecting bay, general waiting room 17 ft 6 x 22 ft
//   6, passage, warm room with boiler, coal room; two face-brick chimneys with cast cement
//   caps and a 16 in ventilator.
//  ESTIMATE: heights scaled from the sheet (flat roof 13.8, hip eave 15.6, ridge 27 ft
//   above grade, roof about 9.7 in 12), window sizes, end openings, floor 1.5 ft; colours
//   are the RSW default (light gray body, dark gray trim, dark roof) - no colour evidence.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
WAIN  = -0.8;
L = 82.33;

BLKS  = [[35, 47.33, 0, 24, 17.22, 0.81, 0, 2.0, 1], [0, 35, 1, 22, 12.9, 0, 4, 1.0, 1]];
PAVS  = [];
WINS  = [[38.7, 1, 2.8, 5.8, 4.5], [44.2, 1, 2.8, 5.8, 4.5], [74.7, 1, 2.8, 5.8, 4.5], [78.8, 1, 2.4, 4.5, 5.5], [78.1, 0, 2.8, 5.8, 4.5], [69.7, 0, 2.8, 5.8, 4.5], [57.9, 0, 5.5, 5.8, 4.5], [45.3, 0, 2.8, 5.8, 4.5], [39.1, 0, 2.4, 4.5, 5.5], [24.6, 1, 4.0, 1.5, 9.0, 1], [19.5, 0, 4.0, 1.5, 9.0, 1], [11, 2, 4.0, 1.5, 9.0, 1], [12, 3, 5.5, 5.8, 4.5]];
DOORS = [[11.8, 1, 5.5, 8.5, 2, 1], [50.2, 1, 2.8, 7.0, 0], [67.1, 1, 2.8, 7.0, 0]];
BAYS  = [[58.8, 1, 10, 2.5, 0]];
CHIMS = [[40.5, 12, 29.5], [62.9, 12, 29.5]];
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
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 95, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
