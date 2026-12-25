// =====================================================================
//  MILWAUKEE ROAD - HARMONY, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Harmony 1954
//  The photographs show: steep hip-roofed waiting room with a cross gable, long low freight part behind, dark paint.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 28 x 28 + 44 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[44, 28, 0, 28, 13.2, 0.55, 5, 4, 0], [0, 44, 4, 24, 12.5, 0.42, 5, 3, 0], [49, 14, 14, 17.5, 13.2, 0.95, 2, 1.4, 0]];
wins   = [[53, 1, 2.4, 6, 3.9, 2], [56, 1, 2.4, 6, 3.9, 2], [59, 1, 2.4, 6, 3.9, 2], [40, 1, 2.8, 6, 3.9, 1], [17.35, 3, 2.6, 6, 3.9, 0], [20.65, 3, 2.6, 6, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [58, 0, 2.8, 5.9, 3.9, 0], [11, 0, 2.8, 6, 3.9, 1], [33, 0, 2.8, 6, 3.9, 1]];
doors  = [[67, 1, 3.2, 7, 0, 0], [34, 1, 3.2, 7, 0, 1], [24, 1, 7, 8, 2, 1], [10, 1, 7, 8, 2, 1], [16, 2, 7, 8, 2, 1], [24, 0, 7, 8, 2, 1]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[60, 14.8, 23.9], [42, 16, 24.5]],
      plat  = [-8, 88, 12, 0.6],
      main  = 0, rooms = [[0, 7.33, 6], [7.33, 9.33, 1], [16.67, 11.33, 0]]);
x_roof(blocks[0], 0, 18, 4, [blocks[1]], true, true);
x_eave(blocks[0], 46, 71);
x_roof(blocks[1], 1, 3.2, 15, [blocks[0]], true, false);
x_eave(blocks[1], 2, 43);
x_band(blocks, wins, doors, bays, 3.4);
