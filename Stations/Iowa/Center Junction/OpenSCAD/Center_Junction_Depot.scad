// =====================================================================
//  MILWAUKEE ROAD - CENTER JUNCTION, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Center Junction 1947 (two photos)
//  The photographs show: board-and-batten gable depot with deep bracketed eaves, two windows in one end and a freight door in the other.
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
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 24, 13.5, 0.55, 1, 4, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [8.33, 0, 2.8, 6, 3.9, 0], [25, 0, 2.8, 6, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [31, 1, 3.2, 7, 0, 0], [41, 1, 7, 8, 2, 0], [12, 3, 7, 8, 2, 0], [41, 0, 7, 8, 2, 0]];
bays   = [[22, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[20, 12, 23.1]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 16, 0], [16, 10.95, 1], [26.95, 23.05, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
