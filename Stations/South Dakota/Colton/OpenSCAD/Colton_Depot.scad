// =====================================================================
//  MILWAUKEE ROAD - COLTON, S.D. DEPOT (used by the elevator until about 2010)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 29 March 2008.
//  ESTIMATE: every size (by eye, about 64 x 26 ft); the bay, windows and passenger door, which had gone by 2008; the sides that the photograph does not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[0, 64, 0, 26, 12.2, 0.42, 0, 5, 0]];
wins  = [[54, 1, 2.8, 6, 3.6, 0], [60, 1, 2.8, 6, 3.6, 0], [56, 0, 2.8, 6, 3.6, 0], [44, 0, 2.8, 6, 3.6, 0]];
doors = [[49, 1, 3.2, 7.2, 0, 0], [26, 1, 8, 8, 2, 0], [9, 1, 8, 8, 2, 0], [20, 0, 8, 8, 2, 0]];
bays  = [[39, 1, 11, 3, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[38, 13, 21.5]], plat = [-8, 80, 12, 0.5], main = 0, rooms = [[0, 32.75, 3], [32.75, 12.25, 1], [45, 19, 0]]);
for (s = [0, 1], x = [2, 15, 33, 46, 57, 62]) if (s == 0 || abs(x - 39) > 5.9) g_brk(blocks[0], s, x, x, 1, 9.5, 4.1, 2.25);
for (y = [2, 13, 24]) for (e = [2, 3]) g_brk(blocks[0], e, y, y, 1, 9.4, 4, 2.4);
