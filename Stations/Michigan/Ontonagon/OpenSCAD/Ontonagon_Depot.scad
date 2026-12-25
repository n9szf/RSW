// =====================================================================
//  MILWAUKEE ROAD - ONTONAGON, MICH. DEPOT (1896)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (web: michiganrailroads.com, MNRHS, MTU Archives 1958 photo, H. Kisor 2010): frame
//   combination depot 93 x 24 ft built 1896 after the Ontonagon fire (25 Aug 1896) burned the
//   first O&BR depot; vertical siding first, later lap siding; one chimney.
//  ESTIMATE: plate 12 ft, gable roof 8 in 12 with 2 ft eaves, operator bay, the passenger /
//   freight split (freight room 45 ft at the east end), openings. RSW default colours.
//   Drawn with lap siding (the later look).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
L = 93;
BLKS  = [[0, 93, 0, 24, 12, 0.67, 1, 2, 0]];
PAVS  = [];
WINS  = [[6, 1, 2.8, 5.5, 4.0], [12, 1, 2.8, 5.5, 4.0], [22, 1, 2.8, 5.5, 4.0], [30, 1, 2.8, 5.5, 4.0], [40, 1, 2.8, 5.5, 4.0], [6, 0, 2.8, 5.5, 4.0], [12, 0, 2.8, 5.5, 4.0], [22, 0, 2.8, 5.5, 4.0], [30, 0, 2.8, 5.5, 4.0], [40, 0, 2.8, 5.5, 4.0], [8, 2, 2.8, 5.5, 4.0], [16, 2, 2.8, 5.5, 4.0]];
DOORS = [[17, 1, 3.5, 8, 0], [17, 0, 3.5, 8, 0], [58, 1, 7, 8, 2], [78, 1, 7, 8, 2], [68, 0, 7, 8, 2]];
BAYS  = [[30, 1, 9, 3]];
CHIMS = [[26, 12, 23.5]];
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

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 105, 10, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
