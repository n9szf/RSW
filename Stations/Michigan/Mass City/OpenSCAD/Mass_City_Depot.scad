// =====================================================================
//  MILWAUKEE ROAD - MASS CITY, MI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Mass 1949
//  The photographs show: gable depot with very deep bracketed eaves, double door with a transom in the end, light over a dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 24, 13.5, 0.5, 1, 5, 0]];
wins   = [[15, 1, 2.8, 5.9, 3.9, 0], [4, 2, 2.8, 6, 3.9, 0], [12, 3, 2.8, 6, 3.9, 0], [8.33, 0, 2.8, 5.9, 3.9, 0], [25, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[8, 1, 3.2, 7, 0, 0], [35, 1, 3.2, 7, 0, 0], [43, 1, 7, 8, 2, 0], [12, 2, 5.4, 7, 1, 0], [43, 0, 7, 8, 2, 0]];
bays   = [[25, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[20, 12, 22.5]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 11.95, 1], [31, 19, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
