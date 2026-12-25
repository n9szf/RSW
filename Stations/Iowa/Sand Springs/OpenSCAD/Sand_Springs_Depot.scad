// =====================================================================
//  MILWAUKEE ROAD - SAND SPRINGS, IOWA DEPOT (abandoned, standing in 1958)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 29 Nov 1958.
//  ESTIMATE: every size (by eye, about 52 x 20 ft), the town side and left-hand end, rooms, colours. The photograph shows a road side; it is drawn as the track side.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
COL_BODY = "#DAD8D0"; COL_TRIM = "#6E6A60";
DEPOT_BRACKETS = false; GABLE_OUT = 2.2; WAIN = 2.1;
blocks = [[0, 52, 0, 20, 11.4, 0.52, 1, 2, 0]];
wins  = [[8.5, 1, 2.8, 6, 3.6, 0], [20.5, 1, 2.8, 6, 3.6, 0], [10, 2, 2.8, 6, 3.6, 0], [9, 0, 2.8, 6, 3.6, 0], [24, 0, 2.8, 6, 3.6, 0]];
doors = [[14.5, 0, 3.2, 7.2, 0, 0], [36.5, 1, 6.5, 7.8, 2, 0], [36.5, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[24, 10, 20.5]], plat = [-8, 68, 12, 0.5], main = 0, rooms = [[0, 17, 0], [17, 10.25, 1], [27.25, 24.75, 3]]);
x_batten(blocks, wins, doors, bays, 0.8, [0]);
