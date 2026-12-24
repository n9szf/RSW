// =====================================================================
//  MILWAUKEE ROAD - BARNARD, S.D. DEPOT (now a house in Columbia)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 16 May 2007.
//  ESTIMATE: every size (by eye, about 46 x 22 ft), the bay and the freight end (changed when it became a house), the sides that the photograph does not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since). The photograph shows only a part of the depot, much altered.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.2; WAIN = 2.1;
blocks = [[0, 46, 0, 22, 12.6, 0.6, 1, 3.6, 0], [23, 10, 13, 11.6, 10.04, 0.5, 5, 0, 1]];
wins  = [[6, 1, 2.8, 6, 3.6, 0], [14, 1, 2.8, 6, 3.6, 0], [6, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [25.815, 1, 2.7, 4.64, 3.8, 1], [30.185, 1, 2.7, 4.64, 3.8, 1], [23.45, 2, 1.6, 4.64, 3.8, 1], [23.45, 3, 1.6, 4.64, 3.8, 1]];
doors = [[15, 2, 3.2, 7.2, 0, 0], [21, 1, 3.2, 7.2, 0, 0], [38, 1, 6.5, 7.8, 2, 0], [38, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[18, 11, 24]], plat = [-8, 62, 12, 0.5], main = 0, rooms = [[0, 18, 0], [18, 11.25, 1], [29.25, 16.75, 3]]);
paint("trim") for (x = [22.9, 32.75]) fbox(x, 24.32, 0.5, 0.35, 0.35, 9.54);
for (s = [0, 1], x = [2, 10, 42]) if (s == 0 || abs(x - 28) > 5.4) g_brk(blocks[0], s, x, x, 1, 9.84, 2.952, 1.62);
for (e = [2, 3]) x_rake(blocks[0], e);
