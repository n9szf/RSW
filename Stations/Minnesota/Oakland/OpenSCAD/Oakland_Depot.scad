// =====================================================================
//  MILWAUKEE ROAD - OAKLAND, MINN. DEPOT (moved; now a museum building)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: a web photograph on rrpicturearchives.net, "Oakland MILW depot".
//  ESTIMATE: every size (by eye, about 42 x 24 ft), the bay and passenger end, which the photograph does not show, rooms, colours (white today). The board on it today reads Milwaukee Junction.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 2.2; WAIN = 2.1;
blocks = [[0, 42, 0, 24, 13.4, 0.55, 1, 4, 0], [11.5, 11, 14, 12.8, 10.8, 0.5, 5, 0, 1]];
wins  = [[26, 1, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [16, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [26, 0, 2.8, 6, 3.6, 0], [12, 3, 2.2, 2, 7.4, 0], [14.585, 1, 2.7, 5.4, 3.8, 1], [19.415, 1, 2.7, 5.4, 3.8, 1], [25.55, 2, 1.7, 5.4, 3.8, 1], [25.55, 3, 1.7, 5.4, 3.8, 1]];
doors = [[39, 1, 3, 7, 0, 0], [34, 1, 5, 8.4, 2, 0], [34, 0, 6, 8.4, 2, 0], [7.5, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 58, 12, 0.5], main = 0, rooms = [[0, 12, 0], [12, 11, 1], [23, 19, 3]]);
paint("trim") for (x = [11.4, 22.25]) fbox(x, 26.52, 0.5, 0.35, 0.35, 10.3);
for (s = [0, 1], x = [2, 10, 24, 30, 37]) if (s == 0 || abs(x - 17) > 5.9) g_brk(blocks[0], s, x, x, 1, 10.6, 3.28, 1.8);
