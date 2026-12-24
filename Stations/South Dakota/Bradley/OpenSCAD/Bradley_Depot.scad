// =====================================================================
//  MILWAUKEE ROAD - BRADLEY, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Bradley (disused, bare wood)
//  The photographs show: gable frame depot with bracketed eaves, high window near one end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 26, 13, 0.5, 1, 2.5, 0]];
wins   = [[9, 1, 2.8, 6, 3.9, 0], [49, 1, 2.8, 6, 3.9, 0], [9, 0, 2.8, 6, 3.9, 0], [27, 0, 2.8, 6, 3.9, 0], [45, 0, 2.8, 6, 3.9, 0]];
doors  = [[20, 1, 7, 8, 2, 0], [42, 1, 3.2, 7, 0, 0], [13, 3, 7, 8, 2, 0], [20, 0, 7, 8, 2, 0]];
bays   = [[32, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[30, 13, 22.5]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 26, 0], [26, 12, 1], [38, 16, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
