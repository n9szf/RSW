// =====================================================================
//  MILWAUKEE ROAD - DE KALB, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: DeKalb 1933 and 1935 (CM&G depot and freight house)
//  The photographs show: a wide freight house with the Chicago Milwaukee & Gary name on its gable, and a two-storey office part at the other end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 84 x 44 + 34 x 40 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 3;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 84, 0, 44, 14.5, 0.45, 5, 3, 0], [84, 34, 4, 40, 22.5, 0.45, 5, 2.5, 0]];
wins   = [[92, 1, 2.8, 6, 5.4, 1], [110, 1, 2.8, 6, 5.4, 1], [92, 1, 2.8, 4.6, 15.5, 1], [101, 1, 2.8, 4.6, 15.5, 1], [110, 1, 2.8, 4.6, 15.5, 1], [36, 3, 2.8, 4.6, 15.5, 1], [24, 3, 2.8, 4.6, 15.5, 1], [12, 3, 2.8, 4.6, 15.5, 1], [36, 3, 2.8, 6, 5.4, 1], [12, 3, 2.8, 6, 5.4, 1], [7, 0, 2.8, 6, 5.4, 0], [21, 0, 2.8, 6, 5.4, 0], [35, 0, 2.8, 6, 5.4, 0], [49, 0, 2.8, 6, 5.4, 0], [63, 0, 2.8, 6, 5.4, 0], [77, 0, 2.8, 6, 5.4, 0], [92.5, 0, 2.8, 6, 5.4, 1], [92.5, 0, 2.8, 4.6, 15.5, 1], [109.5, 0, 2.8, 6, 5.4, 1], [109.5, 0, 2.8, 4.6, 15.5, 1]];
doors  = [[14, 1, 7, 8, 2, 0], [34, 1, 7, 8, 2, 0], [54, 1, 7, 8, 2, 0], [72, 1, 7, 8, 2, 0], [101, 1, 3.2, 7, 0, 1], [29, 2, 7, 8, 2, 0], [15, 2, 7, 8, 2, 0], [24, 3, 3.2, 7, 0, 1], [14, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[96, 24, 34.5]],
      plat  = [-8, 134, 12, 2.1],
      main  = 0, rooms = [[0, 55.05, 3], [55.05, 9.9, 1], [64.95, 19.05, 3]]);
x_roof(blocks[0], 1, 3, 0, [blocks[1]], true, false);
x_eave(blocks[0], 2, 83);
difference() { x_jroof(blocks[1]); fbox(blocks[0][0] + 0.02, -9, 0, blocks[0][1] - 0.04, 99, 99); }
x_eave(blocks[1], 86, 117);
x_floor2(blocks[1], 13.5);
