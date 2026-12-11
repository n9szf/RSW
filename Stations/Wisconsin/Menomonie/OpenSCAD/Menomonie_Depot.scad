// =====================================================================
//  MILWAUKEE ROAD - MENOMONIE, WIS. PASSENGER STATION (1926)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 117, drawing B-3201, Engineering
//   Dept., Chicago (built 1926).
//  KNOWN (from the sheet): 66 x 24 ft frame station, lap siding over a brick base, hip
//   roof with a track-side cross gable carrying the MENOMONIE name board; general waiting
//   room 16 x 23, ticket office 13 x 23 with a small bay, freight room 23 x 34, high
//   platform room at the south end with a big double door.
//  ESTIMATE: eave 11.3 and ridge 19.4 ft above grade (scaled), roof about 6.7 in 12,
//   cross-gable size, window sizes, floor 1.5 ft; colours are the RSW default (light gray
//   body, dark gray trim, dark roof) - no colour evidence.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
WAIN  = 1.8;
L = 66;

BLKS  = [[0, 66, 0, 24, 12.7, 0.56, 0, 2.5, 0], [14.5, 13, 23.8, 1.6, 12.43, 0.75, 2, 1.5, 0]];
PAVS  = [];
WINS  = [[5.4, 1, 3.0, 5.5, 3.8], [21.7, 1, 2.6, 5.5, 3.8, 1], [25.1, 1, 2.6, 5.5, 3.8, 1], [36.9, 1, 5.0, 1.5, 8.0], [58.6, 1, 5.0, 1.5, 8.0], [59.1, 0, 5.0, 1.5, 8.0], [37.8, 0, 5.0, 1.5, 8.0], [23.9, 0, 2.8, 5.5, 3.8], [12.0, 0, 2.8, 5.5, 3.8], [4.6, 0, 2.8, 5.5, 3.8], [7, 2, 2.8, 5.5, 3.8], [17, 2, 2.8, 5.5, 3.8]];
DOORS = [[13.8, 1, 3.0, 7.0, 0], [47.3, 1, 5.5, 7.5, 1], [14, 3, 5.0, 8.0, 1]];
BAYS  = [];
CHIMS = [[17, 12, 22.5]];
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
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 80, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
