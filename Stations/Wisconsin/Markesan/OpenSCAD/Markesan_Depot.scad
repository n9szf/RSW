// =====================================================================
//  MILWAUKEE ROAD - MARKESAN, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Markesan 1951 (three photos); also two colour photos on rrpicturearchives
//  The photographs show: frame depot with stick ornament in the gables, a cross gable over a triple window, two stone-topped chimneys, separate lower freight end, light gray.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 26 + 22 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[22, 46, 0, 26, 13.5, 0.55, 5, 3.5, 0], [0, 22, 2, 24, 12.5, 0.5, 5, 3, 0], [39, 12, 13, 16, 13.5, 0.95, 2, 1.4, 0]];
wins   = [[63, 1, 2.8, 6, 3.9, 0], [56, 1, 2.8, 6, 3.9, 0], [42, 1, 2.4, 6, 3.9, 2], [45, 1, 2.4, 6, 3.9, 2], [48, 1, 2.4, 6, 3.9, 2], [22, 3, 2.8, 6, 3.9, 0], [4, 3, 2.8, 6, 3.9, 0], [29.67, 0, 2.8, 6, 3.9, 0], [45, 0, 2.8, 6, 3.9, 0], [60.33, 0, 2.8, 6, 3.9, 0]];
doors  = [[36, 1, 3.2, 7, 0, 0], [30, 1, 3.2, 7, 0, 0], [10, 1, 7, 8, 2, 1], [16, 3, 3.2, 7, 0, 0], [10, 3, 3.2, 7, 0, 0], [14, 2, 7, 8, 2, 1], [10, 0, 7, 8, 2, 1]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[54, 13, 23.65], [30, 13, 23.65]],
      plat  = [-8, 84, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 9.95, 1], [29, 17, 0]]);
x_roof(blocks[0], 1, 3, 3.2, [blocks[1]], true, true);
x_eave(blocks[0], 24, 67);
x_rake(blocks[0], 3);
x_truss(blocks[0], 3);
x_roof(blocks[1], 1, 3.2, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 21);
x_rake(blocks[1], 2);
x_truss(blocks[1], 2);
x_band(blocks, wins, doors, bays, 3.4);
