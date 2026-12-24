// =====================================================================
//  MILWAUKEE ROAD - BOWDLE, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Bowdle (disused)
//  The photographs show: two-storey gable depot; any one-storey wing is gone.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 36 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 36, 0, 24, 20.5, 0.45, 1, 2, 0]];
wins   = [[30, 1, 2.8, 6, 3.9, 0], [30, 1, 2.8, 4.4, 14, 0], [18, 1, 2.8, 4.4, 14, 0], [6, 1, 2.8, 4.4, 14, 0], [17, 3, 2.8, 4.6, 14, 0], [7, 3, 2.8, 4.6, 14, 0], [17, 3, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [17, 2, 2.8, 4.6, 14, 0], [7, 2, 2.8, 4.6, 14, 0], [9, 0, 2.8, 6, 3.9, 0], [9, 0, 2.8, 4.4, 14, 0], [27, 0, 2.8, 6, 3.9, 0], [27, 0, 2.8, 4.4, 14, 0]];
doors  = [[21, 1, 5.4, 7, 1, 0]];
bays   = [[11, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[18, 12, 28.9]],
      plat  = [-8, 52, 12, 0.6],
      main  = 0, rooms = [[0, 16.95, 1], [16.95, 19.05, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
