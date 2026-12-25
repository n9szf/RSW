// =====================================================================
//  MILWAUKEE ROAD - GRAND RAPIDS (WISCONSIN RAPIDS), WIS. PASSENGER DEPOT (1912)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 78, drawing B-1062, Bridge and
//   Building Dept., Chicago, May 22 1912; Sheet No. 80 (B-1063) is a variant of the same
//   depot.
//  KNOWN (from the sheet): 90 x 25 ft 10 brick depot with a red tile hip roof: baggage and
//   express room 23 ft 3 x 23 ft 10 (left on the track side), coal room, smoking room 20 x
//   23 ft 10, ticket office 12 x 17 ft 3 with a bay to the track, passage with toilets and
//   a vestibule on the town side, general waiting room 31 x 23 ft 10; cross gables with a
//   lunette and cement trim over the office on both sides; open pavilion 25 ft 10 at the
//   waiting-room end on brick piers.
//  ESTIMATE: eave 13.0 and ridge 28 ft above grade (scaled; section gives about 11 ft 4 to
//   the plate), tile roof drawn as plain shingles in the RSW dark roof colour, cross-gable
//   size, window sizes, floor 1.5 ft; colours are the RSW default (light gray body, dark
//   gray trim, dark roof) - no colour evidence.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_ROOF = "#9A4B34";   // red tile roof named on the sheet (24 Dec 2026); the shade is an ESTIMATE
FLOOR = 1.5;
WAIN  = 2.2;
L = 115.8;

BLKS  = [[0, 90, 0, 25.8, 15.82, 0.94, 0, 3.0, 2], [43.0, 18.5, -0.5, 26.8, 14.05, 1.05, 2, 1.0, 2]];
PAVS  = [];
WINS  = [[31.0, 1, 5.0, 5.5, 4.5], [70.8, 1, 5.0, 5.5, 4.5], [78.5, 1, 5.0, 5.5, 4.5], [48, 1, 2.4, 5.5, 4.5, 1], [56.5, 1, 2.4, 5.5, 4.5, 1], [74.4, 0, 5.0, 5.5, 4.5], [58.8, 0, 2.6, 5.5, 4.5], [48.2, 0, 2.6, 5.5, 4.5], [34.1, 0, 5.0, 5.5, 4.5], [8, 2, 2.8, 5.5, 4.5], [18, 2, 2.8, 5.5, 4.5]];
DOORS = [[10.8, 1, 4.5, 7.5, 1], [39.8, 1, 3.0, 7.0, 1], [64.2, 1, 3.0, 7.0, 1], [53.9, 0, 4.0, 7.5, 1], [14.2, 0, 4.5, 7.5, 1], [13, 3, 4.0, 7.5, 1]];
BAYS  = [[52.2, 1, 14.5, 2.5]];
CHIMS = [[23.6, 12.9, 31], [57.1, 12.9, 31]];
POSTS = [[114.8, 1.5, 12.5], [114.8, 24.3, 12.5]];   // [x, y, height] free-standing posts under roofs
ROOFS = [[90, 25.8, 0, 25.8, 15.1, 0.7, 0, 3.0]];   // [x0, len, y0, wid, plate, rise, kind, ov] open shelter roofs (no walls)

module shelter(r) {
    roof(r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]);
    paint("trim") for (y = [r[2] + 0.5, r[2] + r[3] - 1.3]) fbox(r[0], y, r[4] - r[7] * r[5] - 1.6, r[1], 0.8, 1.0);   // beams
}
module post(p) {
    paint("foundation") fbox(p[0] - 0.9, p[1] - 0.9, 0, 1.8, 1.8, 1.0);
    paint("trim") { fbox(p[0] - 0.5, p[1] - 0.5, 1.0, 1.0, 1.0, p[2] - 1.4); fbox(p[0] - 0.7, p[1] - 0.7, p[2] - 0.4, 1.4, 1.4, 0.4); }
}
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 128, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
