// =====================================================================
//  MILWAUKEE ROAD - WOODMAN, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Woodman 1958 (moved off its site)
//  The photographs show: small low gable depot, two windows in the end, bay near the middle.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 18 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 44, 0, 18, 12.1, 0.42, 1, 2.5, 0]];
wins   = [[38, 1, 2.8, 5.95, 3.9, 0], [13, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [33, 0, 2.8, 5.95, 3.9, 0]];
doors  = [[31, 1, 3.2, 7, 0, 0], [10, 1, 7, 8, 2, 0], [9, 2, 5.4, 7, 1, 0], [10, 0, 7, 8, 2, 0]];
bays   = [[21, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[16, 9, 18.88]],
      plat  = [-8, 60, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 11.95, 1], [27, 17, 0]]);

