// =====================================================================
//  MILWAUKEE ROAD - GLENCROSS, S.D. DEPOT (moved to a farm north of the town)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 26 June 2010.
//  ESTIMATE: every size (by eye, about 48 x 20 ft), whether it had a bay, the sides that the photograph does not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 3.8; WAIN = 2.1;
blocks = [[0, 48, 0, 20, 12.6, 0.62, 1, 4.2, 0]];
wins  = [[17, 1, 2.8, 6, 3.6, 0], [21.5, 1, 2.8, 6, 3.6, 0], [26, 1, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0]];
doors = [[35.5, 1, 7, 8, 2, 0], [35.5, 0, 7, 8, 2, 0], [7, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[18, 10, 23.5]], plat = [-8, 64, 12, 0.5], main = 0, rooms = [[0, 15, 0], [15, 13, 1], [28, 20, 3]]);
for (s = [0, 1], x = [2, 12, 30, 41, 46]) if (s == 0 || abs(x - -99) > 0) g_brk(blocks[0], s, x, x, 1, 9.396, 3.444, 1.89);
for (e = [2, 3]) x_rake(blocks[0], e);
