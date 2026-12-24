// =====================================================================
//  MILWAUKEE ROAD - SEQUIM, WA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Sequim Washington depot, early view with train
//  The photographs show: wide low-gabled frame depot with deep eaves, two chimneys close together, large window in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 30 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 30, 13, 0.45, 1, 4.5, 0]];
wins   = [[47, 1, 2.8, 5.88, 3.9, 0], [13.35, 3, 2.6, 6, 3.9, 0], [16.65, 3, 2.6, 6, 3.9, 0], [27, 0, 2.8, 5.88, 3.9, 0], [45, 0, 2.8, 5.88, 3.9, 0]];
doors  = [[39, 1, 3.2, 6.97, 0, 0], [19, 1, 3.2, 6.97, 0, 0], [9, 1, 7, 8, 2, 0], [15, 2, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[29, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[32, 15, 22.75], [26, 15, 22.75]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 11.95, 1], [35, 19, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
