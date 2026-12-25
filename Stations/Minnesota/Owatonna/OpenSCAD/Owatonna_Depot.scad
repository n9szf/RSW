// =====================================================================
//  MILWAUKEE ROAD - OWATONNA, MINN. UNION DEPOT (1887)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (web: west2k Minnesota stations, Waymarking, CBS "Finding Minnesota"): frame union
//   depot of the CM&StP and C&NW built 1887 ($11,200), moved 1977 by R. A. Kaplan (OTC) to
//   Eisenhower Dr and restored to its first look. MPL 7425 = 1918 ICC photo (not yet seen).
//  ESTIMATE: EVERY SIZE - 24 x 80 ft, plate 13 ft, gable roof 9 in 12 with 3 ft bracketed
//   eaves, operator bay, openings, chimneys. RSW default colours (no colour evidence).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
L = 80;
BLKS  = [[0, 80, 0, 24, 13, 0.75, 1, 3, 0]];
PAVS  = [];
WINS  = [[6, 1, 2.8, 5.5, 4.0], [12, 1, 2.8, 5.5, 4.0], [24, 1, 2.8, 5.5, 4.0], [30, 1, 2.8, 5.5, 4.0], [44, 1, 2.8, 5.5, 4.0], [58, 1, 2.8, 5.5, 4.0], [64, 1, 2.8, 5.5, 4.0], [6, 0, 2.8, 5.5, 4.0], [12, 0, 2.8, 5.5, 4.0], [24, 0, 2.8, 5.5, 4.0], [30, 0, 2.8, 5.5, 4.0], [44, 0, 2.8, 5.5, 4.0], [52, 0, 2.8, 5.5, 4.0], [58, 0, 2.8, 5.5, 4.0], [64, 0, 2.8, 5.5, 4.0], [7, 2, 2.8, 5.5, 4.0], [17, 2, 2.8, 5.5, 4.0], [7, 3, 2.8, 5.5, 4.0], [17, 3, 2.8, 5.5, 4.0]];
DOORS = [[18, 1, 3.5, 8, 0], [18, 0, 3.5, 8, 0], [50, 1, 3.5, 8, 0], [72, 1, 6, 8, 2], [72, 0, 6, 8, 2]];
BAYS  = [[37, 1, 10, 3]];
CHIMS = [[30, 12, 25.5], [60, 12, 25.5]];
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

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-8, 96, 12, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
