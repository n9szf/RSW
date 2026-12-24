// =====================================================================
//  MILWAUKEE ROAD - OTRANTO, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 14224.
//  ESTIMATE: every size (by eye, about 24 x 16 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray). The photograph is taken from some way off.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 2.2; WAIN = 2.1;
blocks = [[0, 24, 0, 16, 10.6, 0.55, 1, 2.4, 0]];
wins  = [[5, 2, 2.6, 4.6, 3.8, 0], [18, 1, 2.6, 4.6, 3.8, 0], [8, 0, 2.6, 4.6, 3.8, 0]];
doors = [[10.5, 2, 3, 6.4, 0, 0], [9, 1, 5, 7, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 40, 12, 0.5], main = 0, rooms = [[0, 12, 0], [12, 12, 3]]);
