// =====================================================================
//  MILWAUKEE ROAD - WATAUGA, S.D. DEPOT (moved to a ranch in North Dakota)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 27 June 2010.
//  ESTIMATE: every size (by eye, about 64 x 22 ft), the sides that the photograph does not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.8; WAIN = 2.1;
blocks = [[0, 64, 0, 22, 12.8, 0.58, 1, 3.8, 0], [14, 11, 13, 11.8, 10.196, 0.5, 5, 0, 1]];
wins  = [[8, 3, 2.4, 3, 6.8, 0], [11, 3, 2.4, 3, 6.8, 0], [56, 1, 2.8, 3, 6.4, 0], [38, 1, 2.4, 2.4, 6.8, 0], [4, 1, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [16, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [24, 0, 2.8, 6, 3.6, 0], [46, 0, 2.8, 3, 6.4, 0], [17.085, 1, 2.7, 4.796, 3.8, 1], [21.915, 1, 2.7, 4.796, 3.8, 1], [23.55, 2, 1.7, 4.796, 3.8, 1], [23.55, 3, 1.7, 4.796, 3.8, 1]];
doors = [[47.5, 1, 6, 8.2, 2, 0], [36, 0, 6, 8.2, 2, 0], [9.4, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[20, 11, 24.5]], plat = [-8, 80, 12, 0.5], main = 0, rooms = [[0, 13, 0], [13, 12, 1], [25, 39, 3]]);
paint("trim") for (x = [13.9, 24.75]) fbox(x, 24.52, 0.5, 0.35, 0.35, 9.696);
for (s = [0, 1], x = [2, 29, 43, 52, 62]) if (s == 0 || abs(x - 19.5) > 5.9) g_brk(blocks[0], s, x, x, 1, 9.996, 3.116, 1.71);
for (e = [2, 3]) x_rake(blocks[0], e);
