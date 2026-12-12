// =====================================================================
//  MILWAUKEE ROAD - FARGO, N.D. FARGO & SOUTHERN DEPOT (1884)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (web: Wikipedia "Fargo and Southern Depot", NDSU Fargo history, HMdb 305976):
//   brick depot of the Fargo & Southern, built 1884 at 1101 2nd Ave N (11th St N); line sold to
//   the CM&StP soon after; passenger-only trains ended 1931, mixed 1956; NRHP 1975, burned
//   Dec 1974, delisted 1980. GONE.
//  ESTIMATE: EVERY SIZE AND SHAPE - two storeys (company offices upstairs - a guess), 30 x 72 ft,
//   plate 22 ft, hip roof 8 in 12, openings, chimneys, red brick. The NRHP nomination text
//   (npgallery 75001303) could not be read tonight.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
FLOOR = 1.5;
L = 72;
BLKS  = [[0, 72, 0, 30, 22, 0.67, 0, 2, 2]];
PAVS  = [];
WINS  = [[6, 1, 3, 6, 4], [14, 1, 3, 6, 4], [22, 1, 3, 6, 4], [50, 1, 3, 6, 4], [58, 1, 3, 6, 4], [66, 1, 3, 6, 4], [6, 1, 2.8, 5, 14], [14, 1, 2.8, 5, 14], [22, 1, 2.8, 5, 14], [30, 1, 2.8, 5, 14], [42, 1, 2.8, 5, 14], [50, 1, 2.8, 5, 14], [58, 1, 2.8, 5, 14], [66, 1, 2.8, 5, 14], [6, 0, 3, 6, 4], [14, 0, 3, 6, 4], [22, 0, 3, 6, 4], [30, 0, 3, 6, 4], [42, 0, 3, 6, 4], [50, 0, 3, 6, 4], [58, 0, 3, 6, 4], [66, 0, 3, 6, 4], [6, 0, 2.8, 5, 14], [14, 0, 2.8, 5, 14], [22, 0, 2.8, 5, 14], [30, 0, 2.8, 5, 14], [42, 0, 2.8, 5, 14], [50, 0, 2.8, 5, 14], [58, 0, 2.8, 5, 14], [66, 0, 2.8, 5, 14], [8, 2, 3, 6, 4], [22, 2, 3, 6, 4], [8, 3, 3, 6, 4], [22, 3, 3, 6, 4]];
DOORS = [[30, 1, 4, 9, 0], [42, 1, 4, 9, 0], [36, 0, 4, 9, 0]];
BAYS  = [[36, 1, 10, 3]];
CHIMS = [[18, 15, 34], [54, 15, 34]];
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

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-8, 90, 14, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
