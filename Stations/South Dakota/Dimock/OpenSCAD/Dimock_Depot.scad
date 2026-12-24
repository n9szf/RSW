// =====================================================================
//  MILWAUKEE ROAD - DIMOCK, S.D. DEPOT (now in Mitchell)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 4 May 2008.
//  ESTIMATE: every size (by eye, about 54 x 22 ft), whether it had a bay, the sides that the photograph does not show, rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#B9BEC2"; COL_STONE = "#6B5442"; COL_TRIM = "#6E665C";
DEPOT_BRACKETS = false; GABLE_OUT = 4.4; WAIN = 2.1;
blocks = [[0, 54, 0, 22, 13.4, 0.6, 1, 4.6, 0]];
wins  = [[27, 1, 2.8, 6, 3.6, 0], [18, 1, 2.8, 6, 3.6, 0], [5, 1, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [24, 0, 2.8, 6, 3.6, 0]];
doors = [[35, 1, 5.5, 8.4, 2, 0], [49, 1, 3.4, 6.6, 0, 0], [38, 0, 6.5, 7.8, 2, 0], [9.5, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[24, 11, 25.5]], plat = [-8, 70, 12, 0.5], main = 0, rooms = [[0, 13, 0], [13, 12.25, 1], [25.25, 28.75, 3]]);
g_band(blocks, wins, doors, bays, 2.6, [0]);
for (s = [0, 1], x = [2, 20, 31, 43, 52]) if (s == 0 || abs(x - -99) > 0) g_brk(blocks[0], s, x, x, 1, 10.04, 3.772, 2.07);
for (e = [2, 3]) x_rake(blocks[0], e);
