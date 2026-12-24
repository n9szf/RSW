// =====================================================================
//  MILWAUKEE ROAD - FARMERSBURG, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Farmersburg 1951 and 1960 (four photos)
//  The photographs show: long low gable depot, wide bay near one end, deep eaves on brackets, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 62 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 62, 0, 22, 12.6, 0.45, 1, 3.5, 0]];
wins   = [[5, 1, 2.8, 5.93, 3.9, 0], [29, 1, 2.8, 5.93, 3.9, 0], [11, 2, 2.8, 6, 3.9, 0], [7.75, 0, 2.8, 5.93, 3.9, 0], [23.25, 0, 2.8, 5.93, 3.9, 0], [54.25, 0, 2.8, 5.93, 3.9, 0]];
doors  = [[23, 1, 3.2, 7, 0, 0], [42, 1, 7, 8, 2, 0], [42, 0, 7, 8, 2, 0]];
bays   = [[14, 1, 10, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[26, 11, 20.55]],
      plat  = [-8, 78, 12, 0.6],
      main  = 0, rooms = [[0, 8, 0], [8, 10.95, 1], [18.95, 43.05, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
