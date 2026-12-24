// =====================================================================
//  MILWAUKEE ROAD - BELGRADE, MT DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Milwaukee Road depot at Belgrade, 1961 slide
//  The photographs show: two-storey gable frame depot standing alone, orange with a darker belt between the floors.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 28 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: from the colour photograph (the building as it was then)
COL_BODY = "#C97A34";
COL_TRIM = "#8A4A26";
COL_SASH = COL_TRIM;
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 28, 0, 24, 21, 0.5, 1, 3, 0]];
wins   = [[22, 1, 2.8, 6, 3.9, 0], [21, 1, 2.8, 4.3, 14, 0], [8, 1, 2.8, 4.3, 14, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [17, 3, 2.8, 4.6, 14, 0], [7, 3, 2.8, 4.6, 14, 0], [14, 0, 2.8, 6, 3.9, 0], [14, 0, 2.8, 4.3, 14, 0]];
doors  = [[5, 1, 3.2, 7, 0, 0], [12, 2, 5.4, 7, 1, 0]];
bays   = [[14, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[14, 12, 30]],
      plat  = [-8, 44, 12, 0.6],
      main  = 0, rooms = [[0, 9.33, 6], [9.33, 9.33, 1], [18.67, 9.33, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
