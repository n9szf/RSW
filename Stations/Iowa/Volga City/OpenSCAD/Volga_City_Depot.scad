// =====================================================================
//  MILWAUKEE ROAD - VOLGA CITY, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: C.M. & St. P. Depot, Volga City, Ia., postcard of 1914
//  The photographs show: gable frame depot, blank end wall with the name board, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 42 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 42, 0, 22, 12.8, 0.6, 1, 3, 0]];
wins   = [[16, 1, 2.8, 5.9, 3.9, 0], [15, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [10.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[8, 1, 3.2, 7, 0, 0], [35, 1, 7, 8, 2, 0], [35, 0, 7, 8, 2, 0]];
bays   = [[24, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[16, 11, 22.4]],
      plat  = [-8, 58, 12, 0.6],
      main  = 0, rooms = [[0, 18, 0], [18, 12, 1], [30, 12, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
