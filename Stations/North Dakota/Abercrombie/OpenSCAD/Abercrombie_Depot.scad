// =====================================================================
//  MILWAUKEE ROAD - ABERCROMBIE, ND DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: C.M. & St. Paul Station, Abercrombie, N.D., postcard
//  The photographs show: broad gable depot on a high platform, seen from above.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 48 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2.5;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 48, 0, 26, 13.5, 0.55, 1, 2, 0]];
wins   = [[13, 3, 2.8, 6, 4.9, 0], [19, 2, 2.8, 6, 4.9, 0], [7, 2, 2.8, 6, 4.9, 0], [8, 0, 2.8, 6, 4.9, 0], [24, 0, 2.8, 6, 4.9, 0]];
doors  = [[39, 1, 7, 8, 2, 0], [28, 1, 5.4, 7, 1, 0], [7, 1, 3.2, 7, 0, 0], [39, 0, 7, 8, 2, 0]];
bays   = [[17, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 13, 23.65]],
      plat  = [-8, 64, 12, 1.6],
      main  = 0, rooms = [[0, 11, 0], [11, 9.95, 1], [20.95, 27.05, 3]]);
x_band(blocks, wins, doors, bays, 4.4);
