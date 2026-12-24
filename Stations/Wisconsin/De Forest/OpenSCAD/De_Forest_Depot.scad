// =====================================================================
//  MILWAUKEE ROAD - DE FOREST, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: De Forest Wisconsin depot, colour photo of the restored building
//  The photographs show: gable frame depot with bracketed eaves on a stone-edged platform, painted red with black trim today.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 60 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: from the colour photograph (the building as it was then)
COL_BODY = "#B9452F";
COL_TRIM = "#3A3A38";
COL_SASH = COL_TRIM;
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 60, 0, 24, 13, 0.55, 1, 3, 0]];
wins   = [[34, 1, 2.8, 6, 3.9, 0], [48, 1, 2.8, 6, 3.9, 0], [54, 1, 2.8, 6, 3.9, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [22.5, 0, 2.8, 6, 3.9, 0], [37.5, 0, 2.8, 6, 3.9, 0], [52.5, 0, 2.8, 6, 3.9, 0]];
doors  = [[9, 1, 7, 8, 2, 0], [24, 1, 7, 8, 2, 0], [41, 1, 3.2, 7, 0, 0], [9, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[30, 12, 22.6]],
      plat  = [-8, 76, 12, 0.6],
      main  = 0, rooms = [[0, 24, 3], [24, 12, 1], [36, 24, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
