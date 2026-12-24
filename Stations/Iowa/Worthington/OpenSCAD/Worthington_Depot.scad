// =====================================================================
//  MILWAUKEE ROAD - WORTHINGTON, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Worthington 1959
//  The photographs show: gable depot with a cross gable over the office, one window in the end, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 56 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 56, 0, 24, 12.5, 0.58, 1, 2, 0], [30, 12, 12, 14, 12.5, 0.95, 2, 1.4, 0]];
wins   = [[16, 1, 2.8, 6, 3.9, 0], [33, 1, 2.4, 6, 3.9, 1], [36, 1, 2.4, 6, 3.9, 1], [39, 1, 2.4, 6, 3.9, 1], [49, 1, 2.8, 6, 3.9, 0], [12, 2, 2.8, 6, 3.9, 0], [9.33, 0, 2.8, 6, 3.9, 0], [28, 0, 2.8, 6, 3.9, 0], [46.67, 0, 2.8, 6, 3.9, 0]];
doors  = [[9, 1, 3.2, 7, 0, 0], [24, 1, 3.2, 7, 0, 0], [12, 3, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[24, 12, 22.46]],
      plat  = [-8, 72, 12, 0.6],
      main  = 0, rooms = [[0, 30, 0], [30, 10.95, 1], [40.95, 15.05, 3]]);

