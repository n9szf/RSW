// =====================================================================
//  MILWAUKEE ROAD - WINONA, MINN. PASSENGER STATION (1888)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (NRHP 13000327 nomination, 2013): main block about 24 x 73 ft, two storeys, red
//   pressed brick (Menomonie) on a Mankato limestone base, limestone quoins and bands; steep
//   clipped-gable roof (slate as built) with flared eaves on curved brackets; three-sided
//   track-side operator bay; 13 x 18 one-storey hip-roofed toilet wing at the east end; 34 ft
//   open breezeway to a 24 x 26 brick baggage room. Architect J. T. W. Jennings (CM&StP).
//  ESTIMATE: all heights (plate 21 ft, wing 11 ft, baggage 13 ft), roof pitch, overhangs, window
//   and door places and sizes, chimneys, platform. Clipped gable ends drawn as plain gables.
//   Breezeway roof height and post count. Cupola on the wing and dormers (gone) left off.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#8A3E2E";   // ESTIMATE colour
COL_STONE = "#CDBF98";   // ESTIMATE colour
COL_ROOF = "#4A4A50";   // ESTIMATE colour
COL_TRIM = "#5A3A2A";   // ESTIMATE colour
FLOOR = 1.5;
L = 146;
BLKS  = [[0, 73, 0, 24, 21, 1.0, 1, 2.5, 2], [73, 13, 3, 18, 11, 0.6, 0, 1.5, 2], [120, 26, 0, 24, 13, 0.9, 1, 1.5, 2]];
PAVS  = [[86, 34, 0, 24, 11, 0.35, 1, 1, 5, 2]];
WINS  = [[6, 1, 2.8, 5.5, 4.0], [14, 1, 2.8, 5.5, 4.0], [22, 1, 2.8, 5.5, 4.0], [48, 1, 2.8, 5.5, 4.0], [56, 1, 2.8, 5.5, 4.0], [66, 1, 2.8, 5.5, 4.0], [6, 0, 2.8, 5.5, 4.0], [14, 0, 2.8, 5.5, 4.0], [22, 0, 2.8, 5.5, 4.0], [30, 0, 2.8, 5.5, 4.0], [40, 0, 2.8, 5.5, 4.0], [48, 0, 2.8, 5.5, 4.0], [58, 0, 2.8, 5.5, 4.0], [66, 0, 2.8, 5.5, 4.0], [6, 1, 2.6, 4.5, 14], [14, 1, 2.6, 4.5, 14], [22, 1, 2.6, 4.5, 14], [30, 1, 2.6, 4.5, 14], [44, 1, 2.6, 4.5, 14], [52, 1, 2.6, 4.5, 14], [60, 1, 2.6, 4.5, 14], [66, 1, 2.6, 4.5, 14], [6, 0, 2.6, 4.5, 14], [14, 0, 2.6, 4.5, 14], [22, 0, 2.6, 4.5, 14], [30, 0, 2.6, 4.5, 14], [40, 0, 2.6, 4.5, 14], [48, 0, 2.6, 4.5, 14], [58, 0, 2.6, 4.5, 14], [66, 0, 2.6, 4.5, 14], [7, 2, 2.8, 5.5, 4.0], [17, 2, 2.8, 5.5, 4.0], [79.5, 1, 2.4, 4.0, 5.0, 1]];
DOORS = [[30, 1, 3.5, 8.5, 0], [42, 1, 3.5, 8.5, 0], [70, 0, 3.5, 8.5, 0], [133, 1, 6, 8, 1, 2], [133, 0, 6, 8, 1, 2]];
BAYS  = [[36.5, 1, 10, 3]];
CHIMS = [[18, 12, 32], [55, 12, 32]];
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

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-10, 170, 14, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
