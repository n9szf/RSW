// =====================================================================
//  MILWAUKEE ROAD - SOLDIERS GROVE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Soldiers Grove 1938
//  The photographs show: gable frame depot with deep bracketed eaves on a high platform, freight door in the near end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2.5;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 24, 14, 0.58, 1, 3, 0]];
wins   = [[19, 1, 2.8, 6, 4.9, 0], [45, 1, 2.8, 6, 4.9, 0], [17, 3, 2.8, 6, 4.9, 0], [7, 3, 2.8, 6, 4.9, 0], [25, 0, 2.8, 6, 4.9, 0], [41.67, 0, 2.8, 6, 4.9, 0]];
doors  = [[9, 1, 7, 8, 2, 0], [38, 1, 3.2, 7, 0, 0], [12, 2, 5.4, 7, 1, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[28, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 12, 23.96]],
      plat  = [-8, 66, 12, 1.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 10.95, 1], [34, 16, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 4.4);
