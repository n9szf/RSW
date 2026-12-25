// =====================================================================
//  MILWAUKEE ROAD - ADAMS, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: C.M. & St. P. Depot, Adams, Minn., postcard
//  The photographs show: board-and-batten gable depot, freight door with transom in the end, two chimneys.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 62 x 24 ft), the town side, what the photographs hide, and the rooms.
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
blocks = [[0, 62, 0, 24, 13, 0.5, 1, 2.5, 0]];
wins   = [[7, 1, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [7.75, 0, 2.8, 6, 3.9, 0], [23.25, 0, 2.8, 6, 3.9, 0], [38.75, 0, 2.8, 6, 3.9, 0]];
doors  = [[53, 1, 7, 8, 2, 0], [42, 1, 5.4, 7, 1, 0], [33, 1, 3.2, 7, 0, 0], [15, 1, 3.2, 7, 0, 0], [16, 3, 7, 8, 2, 0], [53, 0, 7, 8, 2, 0]];
bays   = [[24, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[32, 12, 22], [20, 12, 22]],
      plat  = [-8, 78, 12, 0.6],
      main  = 0, rooms = [[0, 18, 0], [18, 12, 1], [30, 32, 3]]);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
