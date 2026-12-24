// =====================================================================
//  MILWAUKEE ROAD - BANGOR, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Bangor Wisconsin depot snapshot
//  The photographs show: steep hip roof with very wide bracketed eaves.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 24, 14.5, 0.7, 0, 5, 0]];
wins   = [[6, 1, 2.8, 5.9, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [8.33, 0, 2.8, 5.9, 3.9, 0], [25, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [35, 1, 3.2, 7, 0, 0], [43, 1, 7, 8, 2, 0], [12, 3, 5.4, 7, 1, 0], [43, 0, 7, 8, 2, 0]];
bays   = [[24, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 12.8, 25.9]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 18, 0], [18, 12, 1], [30, 20, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
