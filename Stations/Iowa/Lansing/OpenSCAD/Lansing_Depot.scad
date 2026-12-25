// =====================================================================
//  MILWAUKEE ROAD - LANSING, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Lansing 1954 (two photos)
//  The photographs show: two-storey board-and-batten depot with bracketed eaves and two chimneys, one-storey freight wing on a platform.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 28 + 32 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 44, 0, 28, 21, 0.45, 5, 3.5, 0], [44, 32, 4, 24, 13, 0.45, 5, 2.5, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [39, 1, 2.8, 6, 3.9, 0], [7, 1, 2.8, 4.22, 14, 0], [17, 1, 2.8, 4.22, 14, 0], [28, 1, 2.8, 4.22, 14, 0], [38, 1, 2.8, 4.22, 14, 0], [50, 1, 2.8, 6, 3.9, 1], [23, 2, 2.8, 4.6, 14, 0], [14, 2, 2.8, 4.6, 14, 0], [5, 2, 2.8, 4.6, 14, 0], [23, 2, 2.8, 6, 3.9, 0], [5, 2, 2.8, 6, 3.9, 0], [11, 0, 2.8, 6, 3.9, 0], [11, 0, 2.8, 4.22, 14, 0], [33, 0, 2.8, 6, 3.9, 0], [33, 0, 2.8, 4.22, 14, 0], [52, 0, 2.8, 6, 3.9, 1]];
doors  = [[13, 1, 3.2, 7, 0, 0], [33, 1, 3.2, 7, 0, 0], [63, 1, 7, 8, 2, 1], [14, 2, 3.2, 7, 0, 0], [16, 3, 7, 8, 2, 1], [63, 0, 7, 8, 2, 1]];
bays   = [[23, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[14, 14, 30.3], [32, 14, 30.3]],
      plat  = [-8, 92, 12, 0.6],
      main  = 0, rooms = [[0, 17, 0], [17, 12, 1], [29, 15, 0]]);
x_roof(blocks[0], 1, 3.2, 3, [blocks[1]], true, true);
x_eave(blocks[0], 2, 43);
x_rake(blocks[0], 2);
x_roof(blocks[1], 1, 0, 3.2, [blocks[0]], false, true);
x_eave(blocks[1], 46, 75);
x_rake(blocks[1], 3);
x_batten(blocks, wins, doors, bays, 3.9, [0, 1]);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
