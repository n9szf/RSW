// =====================================================================
//  MILWAUKEE ROAD - PRAIRIE DU CHIEN, WIS. DEPOT (1864)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (WHS AHI HI3957): Milwaukee & Mississippi (later CM&StP) depot, NE corner of Water
//   and Rolette Sts, 1864, Italianate, drop siding, wide eaves on brackets with pendants;
//   passengers and freight; restored 1994, now a tavern ("The Depot").
//  ESTIMATE: EVERY SIZE - 24 x 90 ft, plate 13 ft, low gable roof 5 in 12 with 3.5 ft bracketed
//   eaves, freight room 40 ft at the north end, openings, chimneys. RSW default colours.
//   Not yet confirmed that this was still the passenger station in 1943/1953 (TDQ).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
L = 90;
BLKS  = [[0, 90, 0, 24, 13, 0.42, 1, 3.5, 0]];
PAVS  = [];
WINS  = [[6, 1, 2.8, 5.5, 4.0], [14, 1, 2.8, 5.5, 4.0], [26, 1, 2.8, 5.5, 4.0], [34, 1, 2.8, 5.5, 4.0], [44, 1, 2.8, 5.5, 4.0], [6, 0, 2.8, 5.5, 4.0], [14, 0, 2.8, 5.5, 4.0], [26, 0, 2.8, 5.5, 4.0], [34, 0, 2.8, 5.5, 4.0], [44, 0, 2.8, 5.5, 4.0], [7, 2, 2.8, 5.5, 4.0], [17, 2, 2.8, 5.5, 4.0]];
DOORS = [[20, 1, 3.5, 8.5, 0], [20, 0, 3.5, 8.5, 0], [60, 1, 8, 8, 2], [78, 1, 8, 8, 2], [70, 0, 8, 8, 2]];
BAYS  = [[38, 1, 10, 3]];
CHIMS = [[24, 12, 20]];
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

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 100, 12, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
