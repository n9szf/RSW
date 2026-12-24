// =====================================================================
//  MILWAUKEE ROAD - CEDAR POINT, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Cedar Point 1960
//  The photographs show: gable depot, plain light end wall with the name board, bracketed eaves.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 22, 13, 0.58, 1, 3, 0]];
wins   = [[19, 1, 2.8, 6, 3.9, 0], [41, 1, 2.8, 6, 3.9, 0], [16, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [23, 0, 2.8, 6, 3.9, 0], [38.33, 0, 2.8, 6, 3.9, 0]];
doors  = [[9, 1, 7, 8, 2, 0], [36, 1, 3.2, 7, 0, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[27, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[30, 11, 22.38]],
      plat  = [-8, 62, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 9.95, 1], [33, 13, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
