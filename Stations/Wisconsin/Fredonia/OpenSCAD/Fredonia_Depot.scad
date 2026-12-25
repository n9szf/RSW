// =====================================================================
//  MILWAUKEE ROAD - FREDONIA, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: R.R. Depot, Fredonia, Wis., postcard copy
//  The photographs show: board-and-batten gable depot with stick ornament, two windows in the end, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 24, 13.5, 0.55, 1, 3, 0]];
wins   = [[17, 1, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [7.67, 0, 2.8, 6, 3.9, 0], [23, 0, 2.8, 6, 3.9, 0]];
doors  = [[10, 1, 3.2, 7, 0, 0], [35, 1, 3.2, 7, 0, 0], [42, 1, 7, 8, 2, 0], [12, 3, 7, 8, 2, 0], [42, 0, 7, 8, 2, 0]];
bays   = [[26, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 12, 23.1]],
      plat  = [-8, 62, 12, 0.6],
      main  = 0, rooms = [[0, 20, 0], [20, 10.95, 1], [30.95, 15.05, 3]]);
x_rake(blocks[0], 2);
x_truss(blocks[0], 2);
x_rake(blocks[0], 3);
x_truss(blocks[0], 3);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
