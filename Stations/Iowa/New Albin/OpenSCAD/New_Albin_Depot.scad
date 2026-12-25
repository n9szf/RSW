// =====================================================================
//  MILWAUKEE ROAD - NEW ALBIN, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: New Albin 1954; also a University of Iowa photo
//  The photographs show: two-storey board-and-batten depot, four windows above and three with a door below in the end, one-storey wing.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 42 x 28 + 26 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 42, 0, 28, 21, 0.5, 5, 3, 0], [42, 26, 6, 22, 12.5, 0.45, 5, 2, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [12, 1, 2.8, 6, 3.9, 0], [7, 1, 2.8, 4.3, 14, 0], [16, 1, 2.8, 4.3, 14, 0], [26, 1, 2.8, 4.3, 14, 0], [36, 1, 2.8, 4.3, 14, 0], [24, 2, 2.8, 4.6, 14, 0], [17, 2, 2.8, 4.6, 14, 0], [11, 2, 2.8, 4.6, 14, 0], [4, 2, 2.8, 4.6, 14, 0], [24, 2, 2.8, 6, 3.9, 0], [18, 2, 2.8, 6, 3.9, 0], [4, 2, 2.8, 6, 3.9, 0], [10.5, 0, 2.8, 6, 3.9, 0], [10.5, 0, 2.8, 4.3, 14, 0], [31.5, 0, 2.8, 6, 3.9, 0], [31.5, 0, 2.8, 4.3, 14, 0]];
doors  = [[33, 1, 3.2, 7, 0, 0], [54, 1, 7, 8, 2, 1], [13.5, 2, 3.2, 7, 0, 0], [17, 3, 7, 8, 2, 1], [54, 0, 7, 8, 2, 1]];
bays   = [[22, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[24, 14, 31]],
      plat  = [-8, 84, 12, 0.6],
      main  = 0, rooms = [[0, 16, 0], [16, 12, 1], [28, 14, 0]]);
x_roof(blocks[0], 1, 3, 3, [blocks[1]], true, true);
x_eave(blocks[0], 2, 41);
x_roof(blocks[1], 1, 0, 3, [blocks[0]], false, true);
x_eave(blocks[1], 44, 67);
x_batten(blocks, wins, doors, bays, 3.9, [0, 1]);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
