// =====================================================================
//  MILWAUKEE ROAD - DURAND, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Durand Wisconsin Milwaukee depot, two colour photos of the disused building
//  The photographs show: long gable frame depot, two chimneys, bracketed eaves, blue-gray with dark red trim in its last years.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 72 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: from the colour photograph (the building as it was then)
COL_BODY = "#8C97A0";
COL_TRIM = "#7E3A34";
COL_SASH = COL_TRIM;
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 72, 0, 24, 13.5, 0.5, 1, 3, 0]];
wins   = [[59, 1, 2.8, 6, 3.9, 0], [66, 1, 2.8, 6, 3.9, 0], [16, 2, 2.8, 6, 3.9, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [21.6, 0, 2.8, 6, 3.9, 0], [36, 0, 2.8, 6, 3.9, 0], [50.4, 0, 2.8, 6, 3.9, 0], [64.8, 0, 2.8, 6, 3.9, 0]];
doors  = [[9, 1, 7, 8, 2, 0], [22, 1, 7, 8, 2, 0], [33, 1, 3.2, 7, 0, 0], [52, 1, 3.2, 7, 0, 0], [7, 2, 3.2, 7, 0, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[42, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[30, 12, 22.5], [50, 12, 22.5]],
      plat  = [-8, 88, 12, 0.6],
      main  = 0, rooms = [[0, 36, 3], [36, 12, 1], [48, 24, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
