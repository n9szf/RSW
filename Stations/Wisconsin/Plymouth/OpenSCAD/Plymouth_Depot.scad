// =====================================================================
//  MILWAUKEE ROAD - PLYMOUTH, WIS. PASSENGER DEPOT (1911)
//  Rib Side Works, 10 Dec 2026.  HAND-BUILT FIRST SHAPE MODEL from the album sheet - not cut
//  into print sections.  Not in the generator (do not let make_depots.py overwrite it).
//  SOURCE (in copyright, private reference - Research Library / RSW / Stations / Standard
//   depots / Album of Depot Plans 1919): Album Sheet No. 75, drawing B-946, Bridge and
//   Building Dept., Chicago, Oct 13 1911.
//  KNOWN (from the sheet): 75 x 24 ft frame depot, lap siding with a belt, hip roof of
//   shingles with about 3.7 ft eaves and knee braces; baggage room 17 ft 6 x 23 (left on
//   the track side), coal bin, smoking room 16 x 23, ticket office 11 ft with a bay to the
//   track, passage and toilets on the town side, main waiting room 27 x 23 (right); two
//   posts carry the eave at the waiting-room end.
//  ESTIMATE: eave 10.0 and ridge 18.2 ft above grade (scaled), roof about 6.2 in 12,
//   window sizes, end windows, posts, floor 1.5 ft; colours are the RSW default (light
//   gray body, dark gray trim, dark roof) - no colour evidence.
//  Shared builder ../../../_common/rsw_depot.scad (y = 0 town side, track side +y, feet).
//  x is measured from the LEFT end of the track-side elevation as drawn; the model is mirrored
//  so the track side reads like the sheet.  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
WAIN  = 1.8;
L = 75;

BLKS  = [[0, 75, 0, 24, 11.92, 0.52, 0, 3.7, 0]];
PAVS  = [];
WINS  = [[17.1, 1, 1.8, 2.5, 7.0], [25.1, 1, 2.8, 5.6, 3.6], [58.8, 1, 2.8, 5.6, 3.6], [67.5, 1, 2.8, 5.6, 3.6], [65.5, 0, 2.8, 5.6, 3.6], [57.2, 0, 2.8, 5.6, 3.6], [48.5, 0, 2.8, 5.6, 3.6], [41.0, 0, 3.5, 2.0, 7.0], [30.6, 0, 2.8, 5.6, 3.6], [23.9, 0, 2.8, 5.6, 3.6], [8, 3, 2.8, 5.6, 3.6], [16, 3, 2.8, 5.6, 3.6], [12, 2, 4.0, 1.5, 7.0]];
DOORS = [[9.7, 1, 6.0, 7.5, 1], [33.2, 1, 2.6, 7.0, 0], [50.0, 1, 2.6, 7.0, 0]];
BAYS  = [[42, 1, 11, 3]];
CHIMS = [[17, 12, 21.5]];
POSTS = [[78, 3, 10.0], [78, 21, 10.0]];   // [x, y, height] free-standing posts under roofs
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
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 90, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
