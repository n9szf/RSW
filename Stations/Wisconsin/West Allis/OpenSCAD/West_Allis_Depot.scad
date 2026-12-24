// =====================================================================
//  MILWAUKEE ROAD - WEST ALLIS, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: West Allis Milwaukee Road depot, rrpicturearchives
//  The photographs show: small frame depot, steep gable with an attic window, blue-gray paint weathered through, high platform at the end door.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 40 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2.5;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 2.2;   // the roof runs this far past the end walls
blocks = [[0, 40, 0, 20, 14, 0.62, 1, 2.2, 0]];
wins   = [[31.35, 1, 2.6, 6, 4.9, 0], [34.65, 1, 2.6, 6, 4.9, 0], [16, 1, 2.8, 6, 4.9, 0], [16, 3, 2.8, 6, 4.9, 0], [10, 3, 2.2, 3.1, 14.4, 0], [30, 0, 2.8, 6, 4.9, 0]];
doors  = [[24, 1, 3.2, 7, 0, 0], [7, 1, 7, 8, 2, 0], [6, 3, 3.2, 7, 0, 0], [10, 2, 7, 8, 2, 0], [7, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[14, 10, 23.2]],
      plat  = [-8, 56, 12, 1.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 10.95, 1], [26, 14, 0]]);
x_band(blocks, wins, doors, bays, 4.4);
