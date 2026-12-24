// =====================================================================
//  MILWAUKEE ROAD - FLANDREAU, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Flandreau (museum)
//  The photographs show: two-storey gable depot with curved stick ornament in the gables; painted red and cream today.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 26, 21, 0.55, 1, 3, 0]];
wins   = [[44, 1, 2.8, 6, 3.9, 0], [37, 1, 2.8, 6, 3.9, 0], [11, 1, 2.8, 6, 3.9, 0], [5, 1, 2.8, 6, 3.9, 0], [41, 1, 2.8, 4.15, 14, 0], [29, 1, 2.8, 4.15, 14, 0], [17, 1, 2.8, 4.15, 14, 0], [6, 1, 2.8, 4.15, 14, 0], [18, 3, 2.8, 4.6, 14, 0], [8, 3, 2.8, 4.6, 14, 0], [18, 3, 2.8, 6, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [8.33, 0, 2.8, 6, 3.9, 0], [8.33, 0, 2.8, 4.15, 14, 0], [25, 0, 2.8, 6, 3.9, 0], [25, 0, 2.8, 4.15, 14, 0], [41.67, 0, 2.8, 6, 3.9, 0], [41.67, 0, 2.8, 4.15, 14, 0]];
doors  = [[30, 1, 3.2, 7, 0, 0], [13, 2, 7, 8, 2, 0]];
bays   = [[21, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[26, 13, 31.15]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 11.95, 1], [27, 23, 0]]);
x_rake(blocks[0], 2);
x_truss(blocks[0], 2);
x_rake(blocks[0], 3);
x_truss(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
