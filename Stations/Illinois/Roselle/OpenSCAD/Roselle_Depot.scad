// =====================================================================
//  MILWAUKEE ROAD - ROSELLE, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Roselle 1953
//  The photographs show: small depot with clipped gables, a pair of windows in the end, one chimney.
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
blocks = [[0, 42, 0, 20, 12.5, 0.5, 5, 3, 0]];
wins   = [[27, 1, 2.8, 5.9, 3.9, 0], [8.35, 3, 2.6, 6, 3.9, 0], [11.65, 3, 2.6, 6, 3.9, 0], [31.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[34, 1, 3.2, 7, 0, 0], [8, 1, 7, 8, 2, 0], [10, 2, 5.4, 7, 1, 0], [8, 0, 7, 8, 2, 0]];
bays   = [[19, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[20, 10, 20.5]],
      plat  = [-8, 58, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 9.95, 1], [25, 17, 0]]);
x_jroof(blocks[0]);
x_eave(blocks[0], 2, 41);
x_band(blocks, wins, doors, bays, 3.4);
