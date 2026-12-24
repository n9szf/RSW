// =====================================================================
//  MILWAUKEE ROAD - CROSS PLAINS, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Depot and train, Cross Plains, Wis., about 1910
//  The photographs show: gable frame depot with deep eaves.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 22, 12.7, 0.55, 1, 3, 0]];
wins   = [[44, 1, 2.8, 5.95, 3.9, 0], [11, 3, 2.8, 6, 3.9, 0], [25, 0, 2.8, 5.95, 3.9, 0], [41.67, 0, 2.8, 5.95, 3.9, 0]];
doors  = [[37, 1, 3.2, 7, 0, 0], [17, 1, 3.2, 7, 0, 0], [8, 1, 7, 8, 2, 0], [11, 2, 7, 8, 2, 0], [8, 0, 7, 8, 2, 0]];
bays   = [[27, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[28, 11, 21.75]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 9.95, 1], [33, 17, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
