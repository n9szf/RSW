// =====================================================================
//  MILWAUKEE ROAD - ORFORDVILLE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Orfordville 1961 (five photos)
//  The photographs show: steep gable depot with stick ornament, a cross gable over the office on the track side, deep bracketed eaves.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 52 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 52, 0, 24, 14, 0.65, 1, 4, 0], [31, 12, 12, 15.5, 14, 0.95, 2, 1.4, 0]];
wins   = [[46, 1, 2.8, 6, 3.9, 0], [34, 1, 2.4, 6, 3.9, 1], [37, 1, 2.4, 6, 3.9, 1], [40, 1, 2.4, 6, 3.9, 1], [21, 1, 2.8, 6, 3.9, 0], [18, 3, 2.8, 6, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [10.35, 2, 2.6, 6, 3.9, 0], [13.65, 2, 2.6, 6, 3.9, 0], [26, 0, 2.8, 6, 3.9, 0], [43.33, 0, 2.8, 6, 3.9, 0]];
doors  = [[27, 1, 3.2, 7, 0, 0], [10, 1, 7, 8, 2, 0], [10, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[34, 12, 24.8]],
      plat  = [-8, 68, 12, 0.6],
      main  = 0, rooms = [[0, 31.05, 3], [31.05, 11.95, 1], [43, 9, 0]]);
x_rake(blocks[0], 2);
x_truss(blocks[0], 2);
x_rake(blocks[0], 3);
x_truss(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
