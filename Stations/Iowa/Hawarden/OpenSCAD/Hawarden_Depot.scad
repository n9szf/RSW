// =====================================================================
//  MILWAUKEE ROAD - HAWARDEN, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 14369 (colour slide) and 14396 (the site later).
//  ESTIMATE: every size (by eye, about 56 x 24 ft), the right-hand end, town side, rooms. Colours read from an old slide that has turned reddish.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#E0D6BE"; COL_STONE = "#8A6A54"; COL_TRIM = "#6E5444"; COL_STUC = "#E0D6BE";
DEPOT_BRACKETS = false; GABLE_OUT = 3.4; WAIN = 2.1;
blocks = [[0, 56, 0, 24, 13.4, 0.56, 1, 3.8, 0], [33.25, 10.5, 14, 12.8, 10.872, 0.5, 5, 0, 1]];
wins  = [[7, 3, 2.8, 6, 3.6, 0], [17, 3, 2.8, 6, 3.6, 0], [50, 1, 2.8, 6, 3.6, 0], [32, 1, 2.8, 6, 3.6, 0], [48, 0, 2.8, 6, 3.6, 0], [30, 0, 2.8, 6, 3.6, 0], [36.2, 1, 2.7, 5.472, 3.8, 1], [40.8, 1, 2.7, 5.472, 3.8, 1], [25.55, 2, 1.7, 5.472, 3.8, 1], [25.55, 3, 1.7, 5.472, 3.8, 1]];
doors = [[45, 1, 3.2, 7.2, 0, 0], [12, 1, 6.5, 7.8, 2, 0], [12, 0, 6.5, 7.8, 2, 0], [26.5, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[33, 12, 25.5]], plat = [-8, 72, 12, 0.5], main = 0, rooms = [[0, 28, 3], [28, 13, 1], [41, 15, 0]]);
paint("trim") for (x = [33.15, 43.5]) fbox(x, 26.52, 0.5, 0.35, 0.35, 10.372);
g_band(blocks, wins, doors, bays, 3.4, [0, 1]);
for (s = [0, 1], x = [2, 20, 29.5, 47, 54]) if (s == 0 || abs(x - 38.5) > 5.65) g_brk(blocks[0], s, x, x, 1, 10.672, 3.116, 1.71);
for (e = [2, 3]) x_rake(blocks[0], e);
