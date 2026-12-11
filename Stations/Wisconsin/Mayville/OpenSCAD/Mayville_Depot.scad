// =====================================================================
//  MILWAUKEE ROAD - MAYVILLE, WIS. PASSENGER AND FREIGHT DEPOT (1897)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 140, drawing 7418, "24 x 100
//   passenger and freight depot as built at Mayville", Bridge and Building Dept., Chicago,
//   July 23 1897, J. U. Nettenstrom architect, C. F. Loweth engineer.
//  KNOWN (from the sheet): 100 ft frame depot, built 20 ft wide at Mayville (note on the
//   sheet: "Mayville depot only 20 ft wide"); freight room with a baggage room at its end
//   (left on the track side), smoking room 9 x 20 and office 14 x 20 with an 11 ft bay to
//   the track, waiting room 23 x 24 (right); lap siding with a belt, gable roof with deep
//   eaves and a scalloped valance, board-and-batten gables, one chimney.
//  ESTIMATE: eave 11.9 and ridge 21.5 ft above grade (scaled), roof about 8.9 in 12, the
//   valance drawn as a plain drop board, town-side openings (side not drawn), window
//   sizes, floor 1.5 ft; colours are the RSW default (light gray body, dark gray trim,
//   dark roof) - no colour evidence.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>

FLOOR = 1.5;
WAIN  = 2.0;
L = 100;

BLKS  = [[0, 100, 0, 20, 14.12, 0.74, 1, 3.0, 0]];
PAVS  = [];
WINS  = [[67.4, 1, 2.8, 5.8, 4.0], [84.3, 1, 2.8, 5.8, 4.0], [58, 0, 2.8, 5.8, 4.0], [70, 0, 2.8, 5.8, 4.0], [80, 0, 2.8, 5.8, 4.0], [92, 0, 2.8, 5.8, 4.0], [4.8, 3, 2.8, 5.8, 4.0], [14.4, 3, 2.8, 5.8, 4.0]];
DOORS = [[7.0, 1, 3.6, 7.5, 0], [75.1, 1, 3.0, 7.5, 0], [9.7, 3, 3.0, 7.5, 0], [25, 0, 6.0, 8.0, 2]];
BAYS  = [[56.3, 1, 10.5, 3]];
CHIMS = [[69.9, 10, 27.6]];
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
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 112, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
    // scalloped valance under the eaves (drawn as a plain drop board) and board-and-batten gables
    paint("trim") for (y = [-2.95, 20 + 2.65]) fbox(-1, y, 11.9 - 1.4, 102, 0.3, 0.8);
    paint("trim") for (x = [-0.12, 100], y = [1 : 1.2 : 19]) let (top = 14.12 + 0.74 * (y < 10 ? y : 20 - y)) if (top > 14.12 + 0.4) fbox(x, y, 14.12 + 0.2, 0.12, 0.15, top - 14.12 - 0.3);
}
