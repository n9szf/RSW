// =====================================================================
//  MILWAUKEE ROAD - RATHDRUM, ID DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1932: one storey, brick veneer, 12 ft walls, eaves about 5 ft deep, a wide splayed bay on the track (west) side; from the north the rooms are baggage, waiting room, office, and a south room with a heater.
//  The version before it is kept as Notes/Rathdrum_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
BRK_WALLS = [0, 2]; BRK_STEP = 9; BRK_MAX = 3.2;
GABLE_OUT = 5;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 69, 0, 24.5, 14.6, 0.52, 1, 5, 2]];
wins   = [[3.8, 0, 2.8, 5.8, 4], [9.5, 0, 2.8, 5.8, 4], [3.8, 1, 2.8, 5.8, 4], [9.5, 1, 2.8, 5.8, 4], [28.5, 0, 2.8, 5.8, 4], [45.5, 0, 2.8, 5.8, 4], [50, 0, 2.8, 5.8, 4], [45.5, 1, 2.8, 5.8, 4], [50, 1, 2.8, 5.8, 4], [7.35, 2, 2.8, 5.8, 4], [17.15, 2, 2.8, 5.8, 4], [12.25, 3, 4, 2, 8]];
doors  = [[14.44, 0, 3.2, 7.2, 0], [14.44, 1, 3.2, 7.2, 0], [41.6, 0, 3.2, 7.2, 0], [41.6, 1, 3.2, 7.2, 0], [61, 0, 5, 7.6, 2], [61, 1, 5, 7.6, 2]];
bays   = [[28, 1, 19, 4.5]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[38, 12.25, 24.17]], plat = [-8, 85, 12, 0.6], rooms = [[0, 19, 6], [19, 19, 1], [38, 15, 0], [53, 16, 2]]);
