// =====================================================================
//  MILWAUKEE ROAD - WALDORF, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: west2k.com Waseca County stations: Waldorf, two colour views and one early
//  The photographs show: small gable frame depot with deep eaves, door and window in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 38 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 38, 0, 22, 12.5, 0.5, 1, 3, 0]];
wins   = [[31, 1, 2.8, 5.9, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [28.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[24, 1, 3.2, 7, 0, 0], [6, 1, 7, 8, 2, 0], [14, 3, 3.2, 7, 0, 0], [11, 2, 7, 8, 2, 0], [6, 0, 7, 8, 2, 0]];
bays   = [[16, 1, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[16, 11, 21]],
      plat  = [-8, 54, 12, 0.6],
      main  = 0, rooms = [[0, 10, 6], [10, 12, 1], [22, 16, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
