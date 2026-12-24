// =====================================================================
//  MILWAUKEE ROAD - AVOCA, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Avoca 1947 (two photos); also the company photograph used before
//  The photographs show: gable depot with two small upstairs windows and a blank wall below them in one end, light over a dark foot.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 62 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 62, 0, 26, 15.6, 0.5, 1, 2.5, 0]];
wins   = [[23, 1, 2.8, 6, 3.9, 0], [43, 1, 2.8, 6, 3.9, 0], [19, 2, 2.4, 4, 11.7, 0], [7, 2, 2.4, 4, 11.7, 0], [19, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [7.75, 0, 2.8, 6, 3.9, 0], [23.25, 0, 2.8, 6, 3.9, 0], [38.75, 0, 2.8, 6, 3.9, 0]];
doors  = [[8, 1, 3.2, 7, 0, 0], [16, 1, 3.2, 7, 0, 0], [53, 1, 7, 8, 2, 0], [53, 0, 7, 8, 2, 0]];
bays   = [[33, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[34, 13, 25.1]],
      plat  = [-8, 78, 12, 0.6],
      main  = 0, rooms = [[0, 27, 0], [27, 11.95, 1], [38.95, 23.05, 3]]);

