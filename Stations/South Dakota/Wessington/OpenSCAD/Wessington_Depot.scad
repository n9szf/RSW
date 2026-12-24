// =====================================================================
//  MILWAUKEE ROAD - WESSINGTON, S.D. DEPOT (passenger part; moved a short way)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 18 May 2007.
//  ESTIMATE: every size (by eye, about 56 x 22 ft); the freight end, which was gone; the eaves and their braces, which had been cut off (marks show where the braces were); the town side, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[0, 56, 0, 22, 13.2, 0.45, 0, 3.4, 0], [31.2, 10.4, 13, 10.8, 11.27, 0.5, 5, 0, 1]];
wins  = [[51.5, 1, 2.8, 6, 3.6, 0], [44, 0, 2.8, 6, 3.6, 0], [30, 0, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [34.123, 1, 2.7, 5.6, 3.8, 1], [38.677, 1, 2.7, 5.6, 3.8, 1]];
doors = [[46, 1, 3.2, 7.2, 0, 0], [9, 1, 6.5, 7.8, 2, 0], [9, 0, 6.5, 7.8, 2, 0], [11, 3, 4.6, 7.6, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[40, 11, 22.5]], plat = [-8, 72, 12, 0.5], main = 0, rooms = [[0, 28, 3], [28, 12, 1], [40, 16, 0]]);
paint("trim") for (x = [31.1, 41.35]) fbox(x, 23.52, 0.5, 0.35, 0.35, 10.77);
for (s = [0, 1], x = [2, 18, 30, 42, 54]) if (s == 0 || abs(x - 36.4) > 5.6) g_brk(blocks[0], s, x, x, 1, 11.07, 2.788, 1.53);
