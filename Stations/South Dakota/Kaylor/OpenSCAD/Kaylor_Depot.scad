// =====================================================================
//  MILWAUKEE ROAD - KAYLOR, S.D. DEPOT (moved a short way north of the town)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 10 Sept 2008.
//  ESTIMATE: every size (by eye, about 34 x 18 ft), the sides that the photograph does not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 4; WAIN = 2.1;
blocks = [[0, 34, 0, 18, 12.4, 0.68, 1, 4.4, 0]];
wins  = [[29, 1, 2.8, 6, 3.6, 0], [5, 3, 2.8, 6, 3.6, 0], [28, 0, 2.8, 6, 3.6, 0], [14, 0, 2.8, 6, 3.6, 0], [16.8, 1, 2.4, 6, 3.6, 0], [20.6, 1, 2.4, 6, 3.6, 0]];
doors = [[25, 1, 3.2, 7.2, 0, 0], [8, 1, 5.4, 8, 2, 0], [8, 0, 5.4, 8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 50, 12, 0.5], main = 0, rooms = [[0, 15, 3], [15, 8, 1], [23, 11, 0]]);
g_band(blocks, wins, doors, bays, 3, [0]);
for (s = [0, 1], x = [2, 12.5, 32]) if (s == 0 || abs(x - -99) > 0) g_brk(blocks[0], s, x, x, 1, 8.808, 3.608, 1.98);
for (e = [2, 3]) x_rake(blocks[0], e);
// flat bay, hardly standing out from the wall
paint("trim") for (x = [14.6, 22.5]) fbox(x, 17.95, 0.6, 0.35, 0.35, 9.4);
