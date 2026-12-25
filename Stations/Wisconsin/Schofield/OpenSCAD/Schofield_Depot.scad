// =====================================================================
//  MILWAUKEE ROAD - SCHOFIELD, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Schofield Wisconsin depot, about 1940
//  The photographs show: board-and-batten frame depot, freight door with a transom in the end wall, bay close to that end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 42 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 42, 0, 20, 13, 0.55, 1, 2.5, 0]];
wins   = [[25, 1, 2.8, 6, 3.9, 0], [15, 3, 2.8, 6, 3.9, 0], [5, 3, 2.8, 6, 3.9, 0], [10.5, 0, 2.8, 6, 3.9, 0], [31.5, 0, 2.8, 6, 3.9, 0]];
doors  = [[18, 1, 3.2, 7, 0, 0], [33, 1, 3.2, 7, 0, 0], [10, 2, 7, 8, 2, 0]];
bays   = [[10, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[15, 10, 21.5]],
      plat  = [-8, 58, 12, 0.6],
      main  = 0, rooms = [[0, 16, 1], [16, 26, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
