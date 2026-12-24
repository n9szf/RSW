// =====================================================================
//  MILWAUKEE ROAD - PITTSVILLE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Pittsville 1952 (two photos)
//  The photographs show: small gable frame depot, bracketed eaves, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 38 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 38, 0, 20, 12.7, 0.55, 1, 3, 0]];
wins   = [[20.35, 1, 2.6, 5.95, 3.9, 0], [23.65, 1, 2.6, 5.95, 3.9, 0], [10, 3, 2.8, 6, 3.9, 0], [28.5, 0, 2.8, 5.95, 3.9, 0]];
doors  = [[30, 1, 3.2, 7, 0, 0], [14, 1, 3.2, 7, 0, 0], [7, 1, 7, 8, 2, 0], [7, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[18, 10, 21.2]],
      plat  = [-8, 54, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 9.95, 1], [25, 13, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
