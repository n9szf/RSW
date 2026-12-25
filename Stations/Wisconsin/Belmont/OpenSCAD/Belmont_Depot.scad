// =====================================================================
//  MILWAUKEE ROAD - BELMONT, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Belmont 1949 (two photos)
//  The photographs show: board-and-batten gable depot with deep bracketed eaves, freight door and attic window in one end, a pair of windows in the other.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 62 x 26 ft), the town side, what the photographs hide, and the rooms.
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
blocks = [[0, 62, 0, 26, 14.5, 0.6, 1, 4, 0]];
wins   = [[35, 1, 2.8, 6, 3.9, 0], [7, 1, 2.8, 6, 3.9, 0], [13, 3, 2.2, 3.6, 14.9, 0], [11.35, 2, 2.6, 6, 3.9, 0], [14.65, 2, 2.6, 6, 3.9, 0], [7.75, 0, 2.8, 6, 3.9, 0], [23.25, 0, 2.8, 6, 3.9, 0], [38.75, 0, 2.8, 6, 3.9, 0], [54.25, 0, 2.8, 6, 3.9, 0]];
doors  = [[46, 1, 7, 8, 2, 0], [26, 1, 3.2, 7, 0, 0], [15, 3, 7, 8, 2, 0], [46, 0, 7, 8, 2, 0]];
bays   = [[17, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[18, 13, 25.3]],
      plat  = [-8, 78, 12, 0.6],
      main  = 0, rooms = [[0, 11, 0], [11, 11.95, 1], [22.95, 39.05, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
