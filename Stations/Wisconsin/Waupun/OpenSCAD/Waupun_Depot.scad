// =====================================================================
//  MILWAUKEE ROAD - WAUPUN, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Waupun 1946
//  The photographs show: gable depot with deep bracketed eaves, the front part a little higher and wider, boards and battens in the gable, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 32 x 28 + 46 x 24 ft), the town side, what the photographs hide, and the rooms.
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
blocks = [[0, 32, 0, 28, 14.5, 0.58, 5, 4, 0], [32, 46, 4, 24, 13.5, 0.5, 5, 4, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [12, 1, 2.8, 6, 3.9, 0], [26, 1, 2.8, 6, 3.9, 0], [55, 1, 2.8, 6, 3.9, 1], [12.35, 2, 2.6, 6, 3.9, 0], [15.65, 2, 2.6, 6, 3.9, 0], [8, 0, 2.8, 6, 3.9, 0], [24, 0, 2.8, 6, 3.9, 0], [39.67, 0, 2.8, 6, 3.9, 1], [55, 0, 2.8, 6, 3.9, 1]];
doors  = [[19, 1, 3.2, 7, 0, 0], [48, 1, 3.2, 7, 0, 1], [67, 1, 7, 8, 2, 1], [16, 3, 7, 8, 2, 1], [67, 0, 7, 8, 2, 1]];
bays   = [[38, 1, 9, 2.5, 1]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[40, 16, 22.5]],
      plat  = [-8, 94, 12, 0.6],
      main  = 1, rooms = [[0, 10.95, 1], [10.95, 35.05, 3]]);
x_roof(blocks[0], 1, 3.2, 3, [blocks[1]], true, true);
x_eave(blocks[0], 2, 31);
x_rake(blocks[0], 2);
x_roof(blocks[1], 1, 0, 3.2, [blocks[0]], false, true);
x_eave(blocks[1], 34, 77);
x_rake(blocks[1], 3);
x_batten(blocks, wins, doors, bays, 3.9, [0, 1]);
x_band(blocks, wins, doors, bays, 3.4);
