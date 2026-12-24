// =====================================================================
//  MILWAUKEE ROAD - EUREKA, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Eureka
//  The photographs show: very long gable frame depot, bracketed eaves, several doors, white over dark.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 80 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 80, 0, 24, 13, 0.5, 1, 3, 0]];
wins   = [[51, 1, 2.8, 6, 3.9, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [8, 0, 2.8, 6, 3.9, 0], [24, 0, 2.8, 6, 3.9, 0], [40, 0, 2.8, 6, 3.9, 0], [72, 0, 2.8, 6, 3.9, 0]];
doors  = [[71, 1, 5.4, 7, 1, 0], [60, 1, 7, 8, 2, 0], [30, 1, 3.2, 7, 0, 0], [19, 1, 7, 8, 2, 0], [8, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [60, 0, 7, 8, 2, 0]];
bays   = [[40, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[36, 12, 22]],
      plat  = [-8, 96, 12, 0.6],
      main  = 0, rooms = [[0, 35.05, 3], [35.05, 10.95, 1], [46, 34, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
