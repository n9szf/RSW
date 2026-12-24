// =====================================================================
//  MILWAUKEE ROAD - SCOTCH GROVE, IOWA DEPOT (abandoned, standing in 1958)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 29 Nov 1958.
//  ESTIMATE: every size (by eye, about 46 x 22 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#DAD8D0"; COL_TRIM = "#6E6A60"; COL_STUC = "#DAD8D0";
DEPOT_BRACKETS = false; GABLE_OUT = 4.6; WAIN = 2.1;
blocks = [[0, 46, 0, 22, 13, 0.55, 1, 4.4, 0], [13.5, 11, 13, 11.8, 10.18, 0.5, 5, 0, 1]];
wins  = [[5, 1, 2.8, 6, 3.6, 0], [6, 2, 2.8, 6, 3.6, 0], [16, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [16.585, 1, 2.7, 4.78, 3.8, 1], [21.415, 1, 2.7, 4.78, 3.8, 1], [23.55, 2, 1.7, 4.78, 3.8, 1], [23.55, 3, 1.7, 4.78, 3.8, 1]];
doors = [[10.5, 1, 3.2, 7.2, 0, 0], [36, 1, 6.5, 7.8, 2, 0], [36, 0, 6.5, 7.8, 2, 0], [28, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[16, 11, 25]], plat = [-8, 62, 12, 0.5], main = 0, rooms = [[0, 13.5, 0], [13.5, 12.5, 1], [26, 20, 3]]);
paint("trim") for (x = [13.4, 24.25]) fbox(x, 24.52, 0.5, 0.35, 0.35, 9.68);
for (s = [0, 1], x = [2, 8, 26, 31.5, 41, 44.5]) if (s == 0 || abs(x - 19) > 5.9) g_brk(blocks[0], s, x, x, 1, 9.98, 3.608, 1.98);
for (e = [2, 3]) x_rake(blocks[0], e);
