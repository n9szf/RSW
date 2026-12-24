// =====================================================================
//  MILWAUKEE ROAD - BALTIC, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Baltic
//  The photographs show: gable frame depot with a bay, large freight door in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 52 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 52, 0, 22, 12.6, 0.52, 1, 3, 0]];
wins   = [[40, 1, 2.8, 5.94, 3.9, 0], [16, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [26, 0, 2.8, 5.94, 3.9, 0], [43.33, 0, 2.8, 5.94, 3.9, 0]];
doors  = [[10, 1, 7, 8, 2, 0], [20, 1, 3.2, 7, 0, 0], [46, 1, 3.2, 7, 0, 0], [11, 2, 7, 8, 2, 0], [10, 0, 7, 8, 2, 0]];
bays   = [[30, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[30, 11, 21.32]],
      plat  = [-8, 68, 12, 0.6],
      main  = 0, rooms = [[0, 24, 3], [24, 12, 1], [36, 16, 0]]);

