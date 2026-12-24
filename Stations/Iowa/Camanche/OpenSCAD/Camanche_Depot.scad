// =====================================================================
//  MILWAUKEE ROAD - CAMANCHE, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: University of Iowa railroadiana photo of Camanche
//  The photographs show: small gable frame depot, dark paint, two windows in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 40 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 40, 0, 20, 12.7, 0.55, 1, 3, 0]];
wins   = [[6, 1, 2.8, 5.95, 3.9, 0], [12, 1, 2.8, 5.95, 3.9, 0], [14, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [10, 0, 2.8, 5.95, 3.9, 0]];
doors  = [[18, 1, 3.2, 7, 0, 0], [35, 1, 7, 8, 2, 0], [10, 3, 7, 8, 2, 0], [35, 0, 7, 8, 2, 0]];
bays   = [[26, 1, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[14, 10, 21.2]],
      plat  = [-8, 56, 12, 0.6],
      main  = 0, rooms = [[0, 20, 0], [20, 12, 1], [32, 8, 6]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
