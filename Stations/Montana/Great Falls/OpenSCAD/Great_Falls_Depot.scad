// =====================================================================
//  MILWAUKEE ROAD - GREAT FALLS, MONT. PASSENGER STATION (1915)
//  Rib Side Works, nightly buildings 11 Dec 2026.  FIRST SHAPE MODEL on the shared builder -
//  not cut into print sections.  Not in the generator (make_depots.py CUSTOM).
//  KNOWN (NRHP 88001119 nomination; historicmt.org): Mission Revival, completed Jan 1915;
//   main block about 45 x 250 ft - two storeys with a one-storey baggage and express section;
//   local "flash" brick on concrete; red tile gable roofs; square tower 135 ft to the top tile
//   with tile Milwaukee Road emblems about 17 x 10 ft on all four faces about 100 ft up;
//   pressed-metal canopies hung on chains over the main and tower doors. J. A. Lindstrand.
//  ESTIMATE: split of the 250 ft (150 two-storey, 100 one-storey), heights, tower 20 ft square
//   and its place, roof pitches, openings, colours (mottled brown-red brick, red tile).
//   Mission parapets, emblems and chain-hung canopies are not drawn yet.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_BRICK = "#8C5E48";   // ESTIMATE colour
COL_ROOF = "#A2503A";   // ESTIMATE colour
COL_TRIM = "#6A4A3A";   // ESTIMATE colour
COL_STONE = "#C8B89A";   // ESTIMATE colour
FLOOR = 1.5;
L = 250;
BLKS  = [[0, 150, 0, 45, 28, 0.45, 1, 2.5, 2], [150, 100, 2, 41, 16, 0.45, 1, 2, 2], [64, 20, -14, 20, 128, 0.7, 0, 1.5, 2]];
PAVS  = [];
WINS  = [[8, 1, 4, 7, 4], [18, 1, 4, 7, 4], [28, 1, 4, 7, 4], [38, 1, 4, 7, 4], [48, 1, 4, 7, 4], [92, 1, 4, 7, 4], [102, 1, 4, 7, 4], [112, 1, 4, 7, 4], [122, 1, 4, 7, 4], [132, 1, 4, 7, 4], [142, 1, 4, 7, 4], [8, 1, 3.5, 5.5, 17], [18, 1, 3.5, 5.5, 17], [28, 1, 3.5, 5.5, 17], [38, 1, 3.5, 5.5, 17], [48, 1, 3.5, 5.5, 17], [58, 1, 3.5, 5.5, 17], [92, 1, 3.5, 5.5, 17], [102, 1, 3.5, 5.5, 17], [112, 1, 3.5, 5.5, 17], [122, 1, 3.5, 5.5, 17], [132, 1, 3.5, 5.5, 17], [142, 1, 3.5, 5.5, 17], [8, 0, 4, 7, 4], [18, 0, 4, 7, 4], [28, 0, 4, 7, 4], [38, 0, 4, 7, 4], [48, 0, 4, 7, 4], [92, 0, 4, 7, 4], [102, 0, 4, 7, 4], [112, 0, 4, 7, 4], [122, 0, 4, 7, 4], [132, 0, 4, 7, 4], [142, 0, 4, 7, 4], [8, 0, 3.5, 5.5, 17], [18, 0, 3.5, 5.5, 17], [28, 0, 3.5, 5.5, 17], [38, 0, 3.5, 5.5, 17], [48, 0, 3.5, 5.5, 17], [92, 0, 3.5, 5.5, 17], [102, 0, 3.5, 5.5, 17], [112, 0, 3.5, 5.5, 17], [122, 0, 3.5, 5.5, 17], [132, 0, 3.5, 5.5, 17], [142, 0, 3.5, 5.5, 17], [74, 0, 4, 8, 40, 2], [74, 0, 4, 8, 70, 2], [74, 0, 4, 8, 100, 2]];
DOORS = [[74, 0, 6, 10, 1, 2], [74, 1, 8, 10, 1], [175, 1, 8, 10, 1, 1], [205, 1, 8, 10, 1, 1], [235, 1, 8, 10, 1, 1], [175, 0, 8, 10, 1, 1]];
BAYS  = [];
CHIMS = [[120, 22, 40]];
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

depot(blocks = BLKS, pavs = PAVS, wins = WINS, doors = DOORS, bays = BAYS, chims = CHIMS, plat = [-10, 280, 16, 0.4]);
for (r = ROOFS) shelter(r);
for (p = POSTS) post(p);
