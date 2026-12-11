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
translate([ft(L), 0, 0]) mirror([1, 0, 0]) {
    depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 105, 12, 0.5]);
    for (r = ROOFS) shelter(r);
    for (p = POSTS) post(p);
}
