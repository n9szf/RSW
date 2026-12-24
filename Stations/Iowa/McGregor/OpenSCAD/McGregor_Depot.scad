// =====================================================================
//  MILWAUKEE ROAD - MCGREGOR, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: McGregor 1948 (two of the four photos; another shows a brick building in the town with the railroad's emblem)
//  The photographs show: two-storey gable depot by the river with a one-storey freight wing, freight door and name board in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 36 x 26 + 34 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[34, 36, 0, 26, 21, 0.45, 5, 3, 0], [0, 34, 0, 26, 13, 0.45, 5, 2.5, 0]];
wins   = [[64, 1, 2.8, 6, 3.9, 0], [63, 1, 2.8, 4.45, 14, 0], [54, 1, 2.8, 4.45, 14, 0], [41, 1, 2.8, 4.45, 14, 0], [19, 3, 2.8, 4.6, 14, 0], [7, 3, 2.8, 4.6, 14, 0], [19, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [43, 0, 2.8, 6, 3.9, 0], [43, 0, 2.8, 4.45, 14, 0], [61, 0, 2.8, 6, 3.9, 0], [61, 0, 2.8, 4.45, 14, 0], [8.5, 0, 2.8, 6, 3.9, 1]];
doors  = [[56, 1, 3.2, 7, 0, 0], [39, 1, 3.2, 7, 0, 0], [24, 1, 7, 8, 2, 1], [10, 1, 7, 8, 2, 1], [13, 2, 7, 8, 2, 1], [24, 0, 7, 8, 2, 1]];
bays   = [[47, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[50, 13, 29.85]],
      plat  = [-8, 86, 12, 0.6],
      main  = 0, rooms = [[0, 7, 6], [7, 12, 1], [19, 17, 0]]);
x_roof(blocks[0], 1, 3, 3, [blocks[1]], true, true);
x_eave(blocks[0], 36, 69);
x_roof(blocks[1], 1, 3, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 33);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
