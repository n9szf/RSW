// =====================================================================
//  MILWAUKEE ROAD - WOOD DALE, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Wood Dale 1946
//  The photographs show: small gable depot with bracketed eaves, one shuttered window in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 42 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 42, 0, 20, 13, 0.58, 1, 3, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [10, 2, 2.8, 6, 3.9, 0], [10.5, 0, 2.8, 6, 3.9, 0]];
doors  = [[23, 1, 3.2, 7, 0, 0], [33, 1, 7, 8, 2, 0], [10, 3, 5.4, 7, 1, 0], [33, 0, 7, 8, 2, 0]];
bays   = [[14, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[16, 10, 21.8]],
      plat  = [-8, 58, 12, 0.6],
      main  = 0, rooms = [[0, 8, 0], [8, 10.95, 1], [18.95, 23.05, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
