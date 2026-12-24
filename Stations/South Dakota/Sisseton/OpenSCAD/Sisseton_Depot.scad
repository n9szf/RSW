// =====================================================================
//  MILWAUKEE ROAD - SISSETON, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Sisseton; also two early postcards
//  The photographs show: long gable-roofed frame depot, two brick chimneys, bracketed eaves, two windows in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 66 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 66, 0, 22, 13, 0.5, 1, 3, 0]];
wins   = [[8, 1, 2.8, 6, 3.9, 0], [28, 1, 2.8, 6, 3.9, 0], [16, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [8.25, 0, 2.8, 6, 3.9, 0], [24.75, 0, 2.8, 6, 3.9, 0], [41.25, 0, 2.8, 6, 3.9, 0]];
doors  = [[18, 1, 3.2, 7, 0, 0], [46, 1, 3.2, 7, 0, 0], [58, 1, 7, 8, 2, 0], [11, 3, 7, 8, 2, 0], [58, 0, 7, 8, 2, 0]];
bays   = [[36, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[14, 11, 21.5], [48, 11, 21.5]],
      plat  = [-8, 82, 12, 0.6],
      main  = 0, rooms = [[0, 30, 0], [30, 12, 1], [42, 24, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
