// =====================================================================
//  MILWAUKEE ROAD - BRANDON, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Brandon 1951; also the 1907 postcard
//  The photographs show: dark gable depot with bracketed eaves, one boarded window in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 22, 13, 0.55, 1, 3, 0]];
wins   = [[7, 1, 2.8, 6, 3.9, 0], [10, 3, 2.8, 6, 3.9, 0], [16, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [9, 0, 2.8, 6, 3.9, 0], [27, 0, 2.8, 6, 3.9, 0]];
doors  = [[44, 1, 7, 8, 2, 0], [34, 1, 3.2, 7, 0, 0], [14, 1, 3.2, 7, 0, 0], [44, 0, 7, 8, 2, 0]];
bays   = [[24, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[26, 11, 22.05]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 18, 0], [18, 12, 1], [30, 24, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
