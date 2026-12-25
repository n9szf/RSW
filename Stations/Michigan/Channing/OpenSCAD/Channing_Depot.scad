// =====================================================================
//  MILWAUKEE ROAD - CHANNING, MICH. DEPOTS (1893 AND C.1907)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (web: MNRHS posts 2462 and 2587, michiganrailroads.com, Iron Mountain Daily News
//   5 Nov 2025): two depots set end to end - the smaller south one of the Milwaukee & Northern
//   ("new and neat depot", Jul 1893) and a larger north one built by the CM&StP by 1907;
//   division point and junction with the Ontonagon branch; dispatcher office a separate
//   building NE of the depot (not drawn). E&LS uses the building today.
//  ESTIMATE: EVERY SIZE AND SHAPE - south depot 20 x 40 ft plate 12, north 24 x 70 plate 13,
//   both frame with gable roofs; openings, chimneys. RSW default colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
L = 110;
BLKS  = [[0, 40, 2, 20, 12, 0.7, 1, 2, 0], [40, 70, 0, 24, 13, 0.7, 1, 2.5, 0]];
PAVS  = [];
WINS  = [[6, 1, 2.8, 5.5, 4.0, 0], [14, 1, 2.8, 5.5, 4.0, 0], [30, 1, 2.8, 5.5, 4.0, 0], [6, 0, 2.8, 5.5, 4.0, 0], [14, 0, 2.8, 5.5, 4.0, 0], [30, 0, 2.8, 5.5, 4.0, 0], [48, 1, 2.8, 5.5, 4.0, 1], [56, 1, 2.8, 5.5, 4.0, 1], [72, 1, 2.8, 5.5, 4.0, 1], [80, 1, 2.8, 5.5, 4.0, 1], [96, 1, 2.8, 5.5, 4.0, 1], [104, 1, 2.8, 5.5, 4.0, 1], [48, 0, 2.8, 5.5, 4.0, 1], [56, 0, 2.8, 5.5, 4.0, 1], [72, 0, 2.8, 5.5, 4.0, 1], [80, 0, 2.8, 5.5, 4.0, 1], [96, 0, 2.8, 5.5, 4.0, 1], [104, 0, 2.8, 5.5, 4.0, 1]];
DOORS = [[22, 1, 3.5, 8, 0, 0], [88, 1, 3.5, 8, 0, 1], [88, 0, 3.5, 8, 0, 1], [60, 1, 3.5, 8, 0, 1]];
BAYS  = [[66, 1, 10, 3, 1]];
CHIMS = [[20, 12, 22.5], [76, 12, 25]];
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

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-6, 122, 14, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
