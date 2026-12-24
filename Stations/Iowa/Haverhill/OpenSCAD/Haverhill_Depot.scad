// =====================================================================
//  MILWAUKEE ROAD - HAVERHILL, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 14008 (the depot) and 14009 (the sign later).
//  ESTIMATE: every size (by eye), the freight part, town side, exact openings, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray). The photograph is small and taken from some way off.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 2.6; WAIN = 2.1;
blocks = [[25.5, 24, 0, 24, 19, 0.62, 5, 2.8, 0], [0, 26, 0, 22, 12, 0.5, 5, 3, 0]];
wins  = [[31, 1, 2.8, 5, 12.4, 0], [44, 1, 2.8, 5, 12.4, 0], [46, 1, 2.8, 5.8, 3.6, 0], [7, 3, 2.8, 5, 12.4, 0], [17, 3, 2.8, 5, 12.4, 0], [7, 3, 2.8, 5.8, 3.6, 0], [17, 3, 2.8, 5.8, 3.6, 0], [31, 0, 2.8, 5, 12.4, 0], [44, 0, 2.8, 5, 12.4, 0], [31, 0, 2.8, 5.8, 3.6, 0]];
doors = [[41.5, 1, 3.2, 7.2, 0, 0], [42, 0, 3.2, 7.2, 0, 0], [12, 1, 6.5, 8, 2, 1], [12, 0, 6.5, 8, 2, 1]];
bays  = [[33.5, 1, 10, 2.8, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[37, 12, 30]], plat = [-6, 62, 12, 0.5], main = 0, rooms = [[0, 12, 1], [12, 12, 0]]);
paint("platform") fbox(-6, 22, 0, 31.5, 2.1, 0.5);
x_floor2(blocks[0], 11);
x_lid(blocks, bays);
x_roof(blocks[0], 1, 2, 2.8, [blocks[1]]);
x_roof(blocks[1], 1, 2.6, 0, [blocks[0]], true, false);
