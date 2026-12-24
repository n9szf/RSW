// =====================================================================
//  MILWAUKEE ROAD - SEYMOUR, IN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Seymour Indiana Milwaukee Road depot, colour photo
//  The photographs show: the small frame office that stood there late, with the SEYMOUR board and Milwaukee sign on the end; light blue-gray.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 18 x 12 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 18, 0, 12, 10, 0.4, 1, 1, 0]];
wins   = [[6, 3, 2.8, 5.2, 3.9, 0], [6, 2, 2.8, 5.2, 3.9, 0], [9, 0, 2.8, 4.5, 3.9, 0]];
doors  = [[7, 1, 3.2, 6.2, 0, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[5, 6, 15.4]],
      plat  = [-8, 34, 12, 0.6],
      main  = 0, rooms = [[0, 18, 0]]);

