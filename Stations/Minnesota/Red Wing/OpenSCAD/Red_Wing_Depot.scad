// =====================================================================
//  MILWAUKEE ROAD - RED WING, MINN. PASSENGER STATION (1905)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (web: Wikipedia Red Wing station, HMdb 49097, Great American Stations): one storey,
//   brown brick with buff geometric brickwork in the gables, quoins; steep gable roof with
//   cross gables over the track-side and street-side entrances; wide track-side porch on
//   columns; built 1904-05 by J. M. Nettenstrom (company architect), combination depot.
//  ESTIMATE: EVERY SIZE (no plan seen) - 26 x 96 ft, plate 13 ft, roof 12 in 12, cross gables
//   22 ft wide; porch 40 ft long; windows, doors, chimneys; colours read from descriptions only.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#6B4632";   // ESTIMATE colour
COL_STONE = "#C9B58C";   // ESTIMATE colour
COL_ROOF = "#3E3B3A";   // ESTIMATE colour
COL_TRIM = "#C9B58C";   // ESTIMATE colour
FLOOR = 1.5;
L = 96;
BLKS  = [[0, 96, 0, 26, 13, 1.0, 1, 2, 2], [37, 22, -3, 32, 13, 1.0, 2, 2, 2]];
PAVS  = [];
WINS  = [[6, 1, 2.8, 5.5, 4.0], [12, 1, 2.8, 5.5, 4.0], [18, 1, 2.8, 5.5, 4.0], [30, 1, 2.8, 5.5, 4.0], [66, 1, 2.8, 5.5, 4.0], [72, 1, 2.8, 5.5, 4.0], [80, 1, 2.8, 5.5, 4.0], [88, 1, 2.8, 5.5, 4.0], [6, 0, 2.8, 5.5, 4.0], [12, 0, 2.8, 5.5, 4.0], [18, 0, 2.8, 5.5, 4.0], [30, 0, 2.8, 5.5, 4.0], [66, 0, 2.8, 5.5, 4.0], [72, 0, 2.8, 5.5, 4.0], [80, 0, 2.8, 5.5, 4.0], [88, 0, 2.8, 5.5, 4.0], [8, 2, 2.8, 5.5, 4.0], [18, 2, 2.8, 5.5, 4.0], [8, 3, 2.8, 5.5, 4.0], [18, 3, 2.8, 5.5, 4.0]];
DOORS = [[48, 1, 4, 9, 0, 1], [48, 0, 4, 9, 0, 1], [80, 1, 6, 8, 1]];
BAYS  = [];
CHIMS = [[24, 13, 29.5], [70, 13, 29.5]];
ROOFS = [[30, 36, 29, 10, 11, 0.35, 1, 1]];   // [x0, len, y0, wid, plate, rise, kind, ov] open porch / shelter roofs
POSTS = [[31, 38.5, 10], [39.5, 38.5, 10], [48, 38.5, 10], [56.5, 38.5, 10], [65, 38.5, 10]];   // [x, y, height]

module shelter(r) {
    roof(r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]);
    paint("trim") for (y = [r[2] + 0.5, r[2] + r[3] - 1.3]) fbox(r[0], y, r[4] - r[7] * r[5] - 1.6, r[1], 0.8, 1.0);
}
module post(p) {
    paint("foundation") fbox(p[0] - 0.9, p[1] - 0.9, 0, 1.8, 1.8, 1.0);
    paint("trim") { fbox(p[0] - 0.5, p[1] - 0.5, 1.0, 1.0, 1.0, p[2] - 1.4); fbox(p[0] - 0.7, p[1] - 0.7, p[2] - 0.4, 1.4, 1.4, 0.4); }
}

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-10, 120, 16, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
