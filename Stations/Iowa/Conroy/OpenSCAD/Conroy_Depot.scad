// =====================================================================
//  MILWAUKEE ROAD - CONROY, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 13282.
//  ESTIMATE: every size (by eye), the right-hand end, town side, exact openings, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 3.4; WAIN = 2.1; COL_STUC = "#BDBDB6";
blocks = [[0, 24, -1, 25, 13.8, 0.5, 5, 3.6, 0], [23.5, 30, 0, 22, 12.4, 0.6, 5, 3.4, 0]];
wins  = [[4.5, 1, 2.8, 6, 3.8, 0], [8, 2, 2.8, 6, 3.8, 0], [17, 2, 2.8, 6, 3.8, 0], [5, 0, 2.8, 6, 3.8, 0], [17, 0, 2.8, 6, 3.8, 0], [11, 3, 4, 2.2, 8, 1]];
doors = [[21.3, 1, 3.2, 7.3, 0, 0], [39, 1, 6.5, 8, 2, 1], [39, 0, 6.5, 8, 2, 1]];
bays  = [[13, 1, 11, 2.8, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[12, 9, 25]], plat = [-8, 70, 12, 0.5], main = 0, rooms = [[0, 8, 4], [8, 16, 0]]);
paint("platform") fbox(24, 22, 0, 38, 2.1, 0.5);
x_roof(blocks[0], 0, 3.6, 3.6, [blocks[1]]);
x_roof(blocks[1], 1, 0, 3.4, [blocks[0]], false, true);
for (s = [0, 1], x = [30, 47, 51.5]) g_brk(blocks[1], s, x, x, 1, 9.8, 2.8, 1.8);
