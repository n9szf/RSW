// =====================================================================
//  MILWAUKEE ROAD - LETCHER, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: MILW Depot Letcher, S.D., 1979
//  The photographs show: the small late depot: a long shed with a freight door and a passenger door.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 28 x 13 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 28, 0, 13, 9.5, 0.45, 1, 1, 0]];
wins   = [[24, 1, 2.8, 3.95, 3.9, 0], [7, 3, 2.8, 4.7, 3.9, 0]];
doors  = [[8, 1, 7, 6.45, 2, 0], [18, 1, 3.2, 6.2, 0, 0], [8, 0, 7, 6.45, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [],
      plat  = [-8, 44, 12, 0.6],
      main  = 0, rooms = [[0, 9.33, 6], [9.33, 9.33, 1], [18.67, 9.33, 0]]);

