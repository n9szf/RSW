// =====================================================================
//  MILWAUKEE ROAD - WINNECONNE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Winneconne 1948 (three photos)
//  The photographs show: tall board-and-batten depot with a round vent in the gable and two chimneys, light paint.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1.5;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 26, 15, 0.55, 1, 1.5, 0]];
wins   = [[8, 1, 2.8, 6, 3.9, 0], [20, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [7.67, 0, 2.8, 6, 3.9, 0], [23, 0, 2.8, 6, 3.9, 0]];
doors  = [[15, 1, 3.2, 7, 0, 0], [37, 1, 7, 8, 2, 0], [13, 2, 3.2, 7, 0, 0], [13, 3, 7, 8, 2, 0], [37, 0, 7, 8, 2, 0]];
bays   = [[25, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[16, 13, 25.15], [32, 13, 25.15]],
      plat  = [-8, 62, 12, 0.6],
      main  = 0, rooms = [[0, 19, 0], [19, 11.95, 1], [30.95, 15.05, 3]]);
x_vent(blocks[0], 2, 16.6, 1.5);
x_batten(blocks, wins, doors, bays, 0.9, [0]);
