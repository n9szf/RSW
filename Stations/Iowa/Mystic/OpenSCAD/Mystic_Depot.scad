// =====================================================================
//  MILWAUKEE ROAD - MYSTIC, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photographs 12376 and 12379.
//  ESTIMATE: every size (by eye, about 54 x 24 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray). The photographs are small and dark, so this is one of the weakest.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C"; COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 3; WAIN = 2.1;
blocks = [[0, 54, 0, 24, 13.4, 0.6, 1, 3.2, 0], [25.5, 11, 14, 12.8, 11.08, 0.5, 5, 0, 1]];
wins  = [[48, 1, 2.8, 6, 3.6, 0], [20, 1, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [16, 2, 2.8, 6, 3.6, 0], [48, 0, 2.8, 6, 3.6, 0], [30, 0, 2.8, 6, 3.6, 0], [28.585, 1, 2.7, 5.6, 3.8, 1], [33.415, 1, 2.7, 5.6, 3.8, 1], [25.55, 2, 1.7, 5.6, 3.8, 1], [25.55, 3, 1.7, 5.6, 3.8, 1]];
doors = [[42, 1, 3.2, 7.2, 0, 0], [10, 1, 6.5, 7.8, 2, 0], [10, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[32, 12, 24]], plat = [-8, 70, 12, 0.5], main = 0, rooms = [[0, 24, 3], [24, 13, 1], [37, 17, 0]]);
paint("trim") for (x = [25.4, 36.25]) fbox(x, 26.52, 0.5, 0.35, 0.35, 10.58);
for (s = [0, 1], x = [2, 16, 24, 38, 52]) if (s == 0 || abs(x - 31) > 5.9) g_brk(blocks[0], s, x, x, 1, 10.88, 2.624, 1.44);
for (e = [2, 3]) x_rake(blocks[0], e);
