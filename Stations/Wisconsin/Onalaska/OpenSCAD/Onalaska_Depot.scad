// =====================================================================
//  MILWAUKEE ROAD - ONALASKA, WIS. DEPOT (old building, disused in 1959)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 19 June 1959.
//  ESTIMATE: nearly everything but the left-hand end: the photograph shows an overgrown building from one corner. Size by eye, about 44 x 24 ft; doors, windows and rooms guessed.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
COL_BODY = "#8E8676"; COL_TRIM = "#57503F";
DEPOT_BRACKETS = false; GABLE_OUT = 1.8; WAIN = 2.1;
blocks = [[0, 44, 0, 24, 13.5, 0.72, 1, 1.6, 0]];
wins  = [[12, 1, 2.8, 6, 3.6, 0], [30.4, 0, 2.8, 6, 3.6, 0], [12, 0, 2.8, 6, 3.6, 0], [12, 3, 2, 2.6, 8.2, 0]];
doors = [[26, 1, 3.2, 7.2, 0, 0], [36, 1, 6.5, 7.8, 2, 0], [36, 0, 6.5, 7.8, 2, 0], [20, 0, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[20, 12, 27]], plat = [-8, 60, 12, 0.5], main = 0, rooms = [[0, 18, 0], [18, 10, 1], [28, 16, 3]]);
x_batten(blocks, wins, doors, bays, 0.8, [0]);
for (e = [2, 3]) x_arch(blocks[0], 12, e, 2.6, 17);
