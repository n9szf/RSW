// =====================================================================
//  MILWAUKEE ROAD - ELNORA, IN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Southern Indiana Railway Depot, Elnora (Flickr)
//  The photographs show: flared hip roof with cross gables, built by the Southern Indiana Railway.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 24, 13.4, 0.6, 3, 4, 0], [20, 12, 12, 15.5, 13.4, 0.95, 2, 1.4, 0]];
wins   = [[6, 1, 2.8, 5.9, 3.9, 0], [23, 1, 2.4, 6, 3.9, 1], [26, 1, 2.4, 6, 3.9, 1], [29, 1, 2.4, 6, 3.9, 1], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [9, 0, 2.8, 5.9, 3.9, 0], [27, 0, 2.8, 5.9, 3.9, 0], [45, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [38, 1, 3.2, 7, 0, 0], [46, 1, 5.4, 7, 1, 0], [12, 3, 5.4, 7, 1, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[20, 12, 27.5]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 20, 0], [20, 10.95, 1], [30.95, 23.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
