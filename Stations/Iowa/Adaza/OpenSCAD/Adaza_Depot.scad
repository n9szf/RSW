// =====================================================================
//  MILWAUKEE ROAD - ADAZA, IOWA SHELTER
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 13937.
//  ESTIMATE: nearly everything: the photograph shows a small building some way off. Size by eye, about 16 x 12 ft; openings, room and colours guessed.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C";
DEPOT_BRACKETS = false; GABLE_OUT = 0.9; WAIN = 2.1;
blocks = [[0, 16, 0, 12, 8.6, 0.48, 1, 0.9, 0]];
wins  = [[6, 2, 2.4, 3, 4.2, 0]];
doors = [[11, 1, 3, 5.7, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-3, 22, 5, 0.3], main = 0, rooms = [[0, 16, 0]]);
