// =====================================================================
//  MILWAUKEE ROAD - PICKERING, IOWA FREIGHT DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 14024.
//  ESTIMATE: every size (by eye, about 28 x 16 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 0.9; WAIN = 2.1; FLOOR = 3.2;
blocks = [[0, 28, 0, 16, 12.6, 0.62, 1, 0.9, 0]];
wins  = [[8, 2, 2.2, 2.6, 9, 0]];
doors = [[18, 1, 6, 7.4, 2, 0], [18, 0, 6, 7.4, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-14, 56, 8, 3], main = 0, rooms = [[0, 28, 3]]);
paint("trim") for (x = [-13.5 : 6 : 41]) fbox(x, 23.6, 0, 0.7, 0.4, 3);
