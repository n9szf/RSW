// =====================================================================
//  MILWAUKEE ROAD - FIRESTEEL, S.D. DEPOT (moved to a farm near Trail City)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 26 June 2010.
//  ESTIMATE: every size (by eye, about 40 x 20 ft), the sides that the photograph does not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 4; WAIN = 2.1;
blocks = [[0, 40, 0, 20, 12.8, 0.6, 1, 3.6, 0]];
wins  = [[5, 1, 2.8, 6, 3.6, 0], [10, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [22.3, 1, 2.4, 6, 3.6, 0]];
doors = [[9.4, 1, 3.2, 7.2, 0, 0], [33, 1, 5, 7.8, 2, 0], [33, 0, 5, 7.8, 2, 0]];
bays  = [[16, 1, 9, 2.6, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 56, 12, 0.5], main = 0, rooms = [[0, 12, 0], [12, 9, 1], [21, 19, 3]]);
g_band(blocks, wins, doors, bays, 3.2, [0]);
for (s = [0, 1], x = [2, 26, 38]) if (s == 0 || abs(x - 16) > 4.9) g_brk(blocks[0], s, x, x, 1, 10.04, 2.952, 1.62);
for (e = [2, 3]) x_rake(blocks[0], e);
