// =====================================================================
//  MILWAUKEE ROAD - NEW LISBON, WIS. PASSENGER STATION (1916)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 98, Engineering Dept., Chicago,
//   Aug 2 1916 (built 1916).
//  KNOWN (from the sheet): 149 ft stucco station in a row: freight room 26 ft 8 x 27 ft 6
//   (with scale) and baggage room 26 x 27 ft 6 and warm room / boiler / coal room under
//   flat tar and gravel roofs (left on the track side), an open arcade, then the passenger
//   part (31 ft 7 + 16 ft 6 + 23 ft 11) under a shingle gable roof with shaped parapet
//   gables - kitchen and lunch room 14 x 25 ft 8 with a horseshoe counter, smoking room 16
//   x 17, passage, ticket office 15 x 21 with a track-side bay under a shaped parapet,
//   general waiting room 23 ft 8 x 30 ft 8; open pavilion 36 ft beyond the waiting room on
//   four columns (26 ft between posts, 32 ft over the roof).
//  ESTIMATE: heights scaled from the sheet (flat roofs and eaves about 15 ft, ridge 22 ft
//   above grade), building widths (freight 29, passenger 32 ft), the shaped parapets drawn
//   as plain gables, window sizes, floor 1.5 ft; colours are the RSW default (light gray
//   body, dark gray trim, dark roof) - no colour evidence.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
WAIN  = -0.8;
L = 185.1;

BLKS  = [[0, 61.9, 0, 29, 15.0, 0, 4, 1.5, 1], [77.1, 72, 0, 32, 15.78, 0.39, 1, 2.0, 1]];
PAVS  = [[61.9, 15.2, 0, 32, 15.0, 0, 4, 1.0, 2, 2], [149.1, 36, 0, 32, 14.5, 0, 4, 1.5, 2, 2]];
WINS  = [[7.1, 1, 4.0, 1.5, 10.0, 0], [38.5, 1, 4.0, 1.5, 10.0, 0], [84.6, 1, 2.8, 5.8, 5.0, 1], [92.7, 1, 2.8, 5.8, 5.0, 1], [135.9, 1, 2.8, 5.8, 5.0, 1], [142.6, 1, 2.8, 5.8, 5.0, 1], [142.4, 0, 2.8, 5.8, 5.0, 1], [135.9, 0, 2.8, 5.8, 5.0, 1], [128.7, 0, 2.8, 5.8, 5.0, 1], [121.6, 0, 2.8, 5.8, 5.0, 1], [113.4, 0, 2.8, 5.8, 5.0, 1], [104.2, 0, 2.8, 5.8, 5.0, 1], [97.1, 0, 2.8, 5.8, 5.0, 1], [54.2, 0, 4.0, 1.5, 10.0, 0], [30.8, 0, 4.0, 1.5, 10.0, 0], [7.3, 0, 4.0, 1.5, 10.0, 0]];
DOORS = [[18.3, 1, 5.5, 8.5, 2, 0], [35.5, 1, 5.5, 8.5, 2, 0], [37.9, 0, 5.5, 8.5, 2, 0], [17.5, 0, 5.5, 8.5, 2, 0], [106.1, 1, 3.0, 7.5, 0, 1], [127.8, 1, 3.0, 7.5, 0, 1], [85.2, 0, 3.0, 7.5, 0, 1], [16, 3, 4.5, 8.0, 1, 1]];
BAYS  = [[116.8, 1, 16, 3, 1]];
CHIMS = [[59, 14, 24], [90, 16, 25], [123, 16, 25]];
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
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-20, 215, 14, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
