// =====================================================================
//  MILWAUKEE ROAD - WETA, S.D. DEPOT (now on Main Street in Kadoka)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 25 June 2010.
//  ESTIMATE: every size (by eye, about 36 x 18 ft), the freight end, town side and right-hand end, rooms, whether it had a bay; drawn with board siding, as the stucco looks later; colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 4.2; WAIN = 2.1;
blocks = [[0, 36, 0, 18, 12.4, 0.74, 1, 4.4, 0]];
wins  = [[4.5, 3, 2.8, 6, 3.6, 0], [13, 3, 2.8, 6, 3.6, 0], [22, 1, 2.8, 6, 3.6, 0], [13.3, 0, 2.8, 6, 3.6, 0], [24, 0, 2.8, 6, 3.6, 0], [9, 2, 2.8, 6, 3.6, 0]];
doors = [[30.5, 1, 3.2, 7.2, 0, 0], [8, 1, 6, 7.8, 2, 0], [8, 0, 6, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 52, 12, 0.5], main = 0, rooms = [[0, 15, 3], [15, 9, 1], [24, 12, 0]]);
for (s = [0, 1], x = [2, 13, 26, 34]) if (s == 0 || abs(x - -99) > 0) g_brk(blocks[0], s, x, x, 1, 8.544, 3.608, 1.98);
for (e = [2, 3]) x_rake(blocks[0], e);
