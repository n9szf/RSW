// =====================================================================
//  MILWAUKEE ROAD - ST. MARIES, IDAHO PASSENGER AND FREIGHT DEPOT (1908)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (web: railpictures 715520 caption, HMdb 122624; MPL 6317 title): combination
//   passenger and freight depot, dated 1908 on its sign, first train 14 May 1909; townspeople
//   had wanted a two-storey stone station. MPL 6317 = 1918 Album of Depot Plans sheet
//   (elevations and floor plan) - NOT YET SEEN: rebuild from it.
//  ESTIMATE: EVERY SIZE AND SHAPE - frame, 24 x 100 ft, plate 13 ft, gable roof 8 in 12 with
//   2.5 ft eaves, freight room 50 ft at the west end, operator bay, openings. Default colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
L = 100;
BLKS  = [[0, 100, 0, 24, 13, 0.67, 1, 2.5, 0]];
PAVS  = [];
WINS  = [[60, 1, 2.8, 5.5, 4.0], [68, 1, 2.8, 5.5, 4.0], [84, 1, 2.8, 5.5, 4.0], [92, 1, 2.8, 5.5, 4.0], [60, 0, 2.8, 5.5, 4.0], [68, 0, 2.8, 5.5, 4.0], [76, 0, 2.8, 5.5, 4.0], [84, 0, 2.8, 5.5, 4.0], [92, 0, 2.8, 5.5, 4.0], [7, 3, 2.8, 5.5, 4.0, 0], [17, 3, 2.8, 5.5, 4.0, 0]];
DOORS = [[52, 1, 3.5, 8, 0], [52, 0, 3.5, 8, 0], [14, 1, 8, 8, 2], [36, 1, 8, 8, 2], [25, 0, 8, 8, 2]];
BAYS  = [[76, 1, 10, 3]];
CHIMS = [[64, 12, 22], [88, 12, 22]];
ROOFS = [];   // [x0, len, y0, wid, plate, rise, kind, ov] open porch / shelter roofs
POSTS = [];   // [x, y, height]

module shelter(r) {
    roof(r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]);
    paint("trim") for (y = [r[2] + 0.5, r[2] + r[3] - 1.3]) fbox(r[0], y, r[4] - r[7] * r[5] - 1.6, r[1], 0.8, 1.0);
}
module post(p) {
    paint("foundation") fbox(p[0] - 0.9, p[1] - 0.9, 0, 1.8, 1.8, 1.0);
    paint("trim") { fbox(p[0] - 0.5, p[1] - 0.5, 1.0, 1.0, 1.0, p[2] - 1.4); fbox(p[0] - 0.7, p[1] - 0.7, p[2] - 0.4, 1.4, 1.4, 0.4); }
}

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 112, 12, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
