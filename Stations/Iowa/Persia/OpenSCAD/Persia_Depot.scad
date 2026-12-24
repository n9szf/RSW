// =====================================================================
//  MILWAUKEE ROAD - PERSIA, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Persia Iowa depot postcard
//  The photographs show: plain gable frame depot, blank end wall with the name board, light band at the bottom.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 22, 12.5, 0.55, 1, 2, 0]];
wins   = [[18, 1, 2.8, 6, 3.9, 0], [42, 1, 2.8, 6, 3.9, 0], [15, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [23, 0, 2.8, 6, 3.9, 0], [38.33, 0, 2.8, 6, 3.9, 0]];
doors  = [[8, 1, 7, 8, 2, 0], [36, 1, 3.2, 7, 0, 0], [8, 0, 7, 8, 2, 0]];
bays   = [[26, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 11, 21.55]],
      plat  = [-8, 62, 12, 0.6],
      main  = 0, rooms = [[0, 20, 3], [20, 12, 1], [32, 14, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
