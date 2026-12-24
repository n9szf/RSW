// =====================================================================
//  MILWAUKEE ROAD - JUNCTION CITY, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: three views of Junction City, one a postcard
//  The photographs show: hip-roofed depot at the Soo Line crossing with an eight-sided two-storey signal tower on the corner.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 30 x 24 + 40 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[40, 30, 0, 24, 13, 0.45, 5, 3.5, 0], [0, 40, 0, 24, 12.8, 0.5, 5, 3.5, 0]];
wins   = [[46, 1, 2.8, 6, 3.9, 0], [35, 1, 2.8, 5.95, 3.9, 1], [8, 3, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 1], [7, 2, 2.8, 6, 3.9, 1], [55, 0, 2.8, 6, 3.9, 0], [30, 0, 2.8, 5.95, 3.9, 1]];
doors  = [[53, 1, 3.2, 7, 0, 0], [28, 1, 3.2, 7, 0, 1], [16, 1, 5.4, 7, 1, 1], [6, 1, 7, 8, 2, 1], [6, 0, 7, 8, 2, 1]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[46, 12.8, 21.4], [36, 12.8, 21.8]],
      plat  = [-8, 86, 12, 0.6],
      main  = 1, rooms = [[0, 31.05, 3], [31.05, 8.95, 1]]);
x_roof(blocks[0], 0, 15.5, 3.5, [blocks[1]], true, true);
x_eave(blocks[0], 42, 69);
x_roof(blocks[1], 0, 3.5, 15.5, [blocks[0]], true, false);
x_eave(blocks[1], 2, 39);
x_band(blocks, wins, doors, bays, 3.4);
x_tower(67, 25, 6.5, 12, 23);
