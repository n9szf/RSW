// =====================================================================
//  MILWAUKEE ROAD - LILY, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Lily South Dakota depot, about 1950
//  The photographs show: gable frame depot with deep bracketed eaves, blank end wall, dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 24, 13, 0.55, 1, 3, 0]];
wins   = [[17, 1, 2.8, 6, 3.9, 0], [42, 1, 2.8, 6, 3.9, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [7.67, 0, 2.8, 6, 3.9, 0], [23, 0, 2.8, 6, 3.9, 0], [38.33, 0, 2.8, 6, 3.9, 0]];
doors  = [[9, 1, 5.4, 7, 1, 0], [36, 1, 3.2, 7, 0, 0]];
bays   = [[26, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[18, 12, 22.6]],
      plat  = [-8, 62, 12, 0.6],
      main  = 0, rooms = [[0, 20, 3], [20, 12, 1], [32, 14, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
