// =====================================================================
//  MILWAUKEE ROAD - CONOVER, IOWA SHELTER AND FREIGHT SHED
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 14941.
//  ESTIMATE: every size (by eye), which building came first, the sides that the photograph does not show, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
GABLE_OUT = 0.9; DEPOT_BRACKETS = false; WAIN = 2.1;
// block 0 the freight shed, block 1 the shelter
blocks = [[0, 24, 0, 16, 9.6, 0.55, 1, 0.9, 0], [34, 10, 5, 8, 8, 0.6, 1, 0.8, 0]];
wins  = [[9, 2, 2.2, 2.6, 4, 1]];
doors = [[8, 3, 7, 7.2, 2, 0], [40.5, 1, 2.8, 4.8, 0, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = [], chims = [], plat = [-3, 52, 5, 0.3], main = 0, rooms = [[0, 24, 3]]);
paint("platform") fbox(24, 13, 0, 25, 3.1, 0.3);
