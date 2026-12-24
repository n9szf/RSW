// =====================================================================
//  MILWAUKEE ROAD - ZWINGLE, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Zwingle Iowa narrow-gauge depot, with motor car
//  The photographs show: small narrow-gauge depot, gable roof, one chimney, light end wall over a dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 34 x 16 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 34, 0, 16, 11.5, 0.6, 1, 2, 0]];
wins   = [[26, 1, 2.8, 5.2, 3.9, 0], [14, 1, 2.8, 5.2, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [25.5, 0, 2.8, 5.2, 3.9, 0]];
doors  = [[20, 1, 3.2, 6.3, 0, 0], [6, 1, 7, 7.7, 2, 0], [8, 2, 7, 8, 2, 0], [6, 0, 7, 7.7, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[16, 8, 19.3]],
      plat  = [-8, 50, 12, 0.6],
      main  = 0, rooms = [[0, 11.33, 6], [11.33, 11.33, 1], [22.67, 11.33, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
