// =====================================================================
//  MILWAUKEE ROAD - HOKAH, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Hokah 1954; also a postcard, C.M. & St.P., Hokah
//  The photographs show: board-and-batten depot with a round vent in the gable, deep bracketed eaves, two chimneys.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 60 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 60, 0, 26, 14, 0.52, 1, 3.5, 0]];
wins   = [[18, 1, 2.8, 6, 3.9, 0], [12, 1, 2.8, 6, 3.9, 0], [18, 3, 2.8, 6, 3.9, 0], [18, 2, 2.8, 6, 3.9, 0], [8, 2, 2.8, 6, 3.9, 0], [7.5, 0, 2.8, 6, 3.9, 0], [22.5, 0, 2.8, 6, 3.9, 0], [37.5, 0, 2.8, 6, 3.9, 0]];
doors  = [[52, 1, 7, 8, 2, 0], [40, 1, 5.4, 7, 1, 0], [6, 1, 3.2, 7, 0, 0], [52, 0, 7, 8, 2, 0]];
bays   = [[29, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[40, 13, 23.76], [26, 13, 23.76]],
      plat  = [-8, 76, 12, 0.6],
      main  = 0, rooms = [[0, 23, 0], [23, 9.95, 1], [32.95, 27.05, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_vent(blocks[0], 3, 15.6, 1.5);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
