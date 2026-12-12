// =====================================================================
//  MILWAUKEE ROAD - MITCHELL, S.D. PASSENGER STATION (1909)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (NRHP Mitchell Historic Commercial District nomination): Neoclassical Revival,
//   brick with cut-stone trim on concrete, square brick pilasters with stone bases and caps,
//   dentiled pediment, fanlight with stone keystone over the doors; asphalt shingle roof.
//   Built 1909; restaurant since 1990 (210 S. Main St).
//  ESTIMATE: EVERY SIZE - 28 x 120 ft, one storey, plate 14 ft, hip roof 7 in 12, a pedimented
//   cross gable 24 ft wide over the street door; openings, chimneys; brick colour (red default).
//   Pilasters and dentils not drawn.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_STONE = "#CFC3A4";   // ESTIMATE colour
COL_TRIM = "#CFC3A4";   // ESTIMATE colour
COL_ROOF = "#4E4A46";   // ESTIMATE colour
FLOOR = 1.5;
L = 120;
BLKS  = [[0, 120, 0, 28, 14, 0.58, 0, 2, 2], [34, 24, -2, 32, 14, 0.58, 2, 1.5, 2]];
PAVS  = [];
WINS  = [[6, 1, 3, 6.5, 4], [14, 1, 3, 6.5, 4], [22, 1, 3, 6.5, 4], [30, 1, 3, 6.5, 4], [62, 1, 3, 6.5, 4], [70, 1, 3, 6.5, 4], [78, 1, 3, 6.5, 4], [6, 0, 3, 6.5, 4], [14, 0, 3, 6.5, 4], [22, 0, 3, 6.5, 4], [30, 0, 3, 6.5, 4], [62, 0, 3, 6.5, 4], [70, 0, 3, 6.5, 4], [46, 0, 3, 4, 10.5, 1], [8, 2, 3, 6.5, 4], [20, 2, 3, 6.5, 4]];
DOORS = [[46, 0, 5, 9, 0, 1], [46, 1, 5, 9, 0], [92, 1, 6, 8, 1], [108, 1, 6, 8, 1]];
BAYS  = [[52, 1, 10, 3]];
CHIMS = [[30, 14, 24], [100, 14, 24]];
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

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-10, 140, 14, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
