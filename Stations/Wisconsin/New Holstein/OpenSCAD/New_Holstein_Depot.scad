// =====================================================================
//  MILWAUKEE ROAD - NEW HOLSTEIN, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Milwaukee & Northern Railway Historical Society (mnrhs.org), three photos of New Holstein
//  The photographs show: board-and-batten depot with stick ornament in the gables, three hooded windows in the passenger end, freight door in the other.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 24 ft), the town side, what the photographs hide, and the rooms.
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
blocks = [[0, 50, 0, 24, 13.5, 0.55, 1, 3, 0]];
wins   = [[20, 3, 2.8, 6, 3.9, 0], [12, 3, 2.8, 6, 3.9, 0], [4, 3, 2.8, 6, 3.9, 0], [25, 0, 2.8, 6, 3.9, 0], [41.67, 0, 2.8, 6, 3.9, 0]];
doors  = [[42, 1, 3.2, 7, 0, 0], [21, 1, 3.2, 7, 0, 0], [9, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[31, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[28, 12, 23.1]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 27.05, 3], [27.05, 9.95, 1], [37, 13, 0]]);
x_rake(blocks[0], 2);
x_truss(blocks[0], 2);
x_rake(blocks[0], 3);
x_truss(blocks[0], 3);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
