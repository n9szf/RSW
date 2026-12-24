// =====================================================================
//  MILWAUKEE ROAD - MONTPELIER, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 14629.
//  ESTIMATE: every size (by eye, about 52 x 24 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray). The photograph is dark and scratched.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#8E8676"; COL_TRIM = "#57503F";
DEPOT_BRACKETS = false; GABLE_OUT = 4.4; WAIN = 2.1;
blocks = [[0, 52, 0, 24, 13.8, 0.6, 1, 5, 0]];
wins  = [[6, 1, 2.8, 6, 3.6, 0], [34, 1, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [34, 0, 2.8, 6, 3.6, 0]];
doors = [[16, 2, 3.2, 7.2, 0, 0], [12, 1, 3.2, 7.2, 0, 0], [43, 1, 6.5, 7.8, 2, 0], [43, 0, 6.5, 7.8, 2, 0]];
bays  = [[22, 1, 10, 2.8, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[18, 12, 26], [32, 12, 25.5]], plat = [-8, 68, 12, 0.5], main = 0, rooms = [[0, 15, 0], [15, 14, 1], [29, 23, 3]]);
for (s = [0, 1], x = [2, 9, 30, 38, 50]) if (s == 0 || abs(x - 22) > 5.4) g_brk(blocks[0], s, x, x, 1, 10.2, 4.1, 2.25);
for (e = [2, 3]) x_rake(blocks[0], e);
