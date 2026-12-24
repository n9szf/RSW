// =====================================================================
//  MILWAUKEE ROAD - DAVIS, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Davis 1953 and undated
//  The photographs show: gable frame depot with very deep eaves, one window in the end, dark lower walls; two small sheds beside it are not modelled.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 56 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 56, 0, 24, 13.2, 0.5, 1, 4.5, 0]];
wins   = [[50, 1, 2.8, 5.85, 3.9, 0], [12, 3, 2.8, 6, 3.9, 0], [28, 0, 2.8, 5.85, 3.9, 0], [46.67, 0, 2.8, 5.85, 3.9, 0]];
doors  = [[43, 1, 3.2, 6.95, 0, 0], [22, 1, 3.2, 6.95, 0, 0], [10, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [10, 0, 7, 8, 2, 0]];
bays   = [[32, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 12, 22.2]],
      plat  = [-8, 72, 12, 0.6],
      main  = 0, rooms = [[0, 27.05, 3], [27.05, 10.95, 1], [38, 18, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
