// =====================================================================
//  MILWAUKEE ROAD - BROKAW, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Brokaw Wisconsin colour photo with a train
//  The photographs show: small hip-roofed depot, wide eaves, light blue-gray over darker blue.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 38 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: from the colour photograph (the building as it was then)
COL_BODY = "#93A9BE";
COL_TRIM = "#3F566F";
COL_SASH = COL_TRIM;
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 38, 0, 20, 12.8, 0.45, 0, 4, 0]];
wins   = [[6, 1, 2.8, 5.9, 3.9, 0], [10, 2, 2.8, 6, 3.9, 0], [9.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[12, 1, 3.2, 7, 0, 0], [31, 1, 7, 8, 2, 0], [10, 3, 5.4, 7, 1, 0], [31, 0, 7, 8, 2, 0]];
bays   = [[20, 1, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[18, 10.8, 20.3]],
      plat  = [-8, 54, 12, 0.6],
      main  = 0, rooms = [[0, 14, 0], [14, 12, 1], [26, 12, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
