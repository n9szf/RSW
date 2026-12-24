// =====================================================================
//  MILWAUKEE ROAD - FAULKTON, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Faulkton South Dakota depot postcard
//  The photographs show: long depot in two parts, the front gable higher than the freight part behind.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 26 x 26 + 42 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[42, 26, 0, 26, 15, 0.5, 5, 2.5, 0], [0, 42, 2, 24, 12.5, 0.5, 5, 2.5, 0]];
wins   = [[62, 1, 2.8, 6, 3.9, 0], [34, 1, 2.8, 6, 3.9, 1], [19, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [55, 0, 2.8, 6, 3.9, 0], [10.5, 0, 2.8, 6, 3.9, 1], [31.5, 0, 2.8, 6, 3.9, 1]];
doors  = [[54, 1, 3.2, 7, 0, 0], [22, 1, 7, 8, 2, 1], [9, 1, 7, 8, 2, 1], [14, 2, 7, 8, 2, 1], [22, 0, 7, 8, 2, 1]];
bays   = [[47, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[54, 13, 24.5], [28, 14, 21.5]],
      plat  = [-8, 84, 12, 0.6],
      main  = 0, rooms = [[0, 9.33, 1], [9.33, 16.67, 0]]);
x_roof(blocks[0], 1, 3, 2.5, [blocks[1]], true, true);
x_eave(blocks[0], 44, 67);
x_roof(blocks[1], 1, 2.5, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 41);
x_band(blocks, wins, doors, bays, 3.4);
