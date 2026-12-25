// =====================================================================
//  MILWAUKEE ROAD - CHASKA, MN DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 005: one storey, with a waiting room at the north-west end, an office with a small bay on the track side, a freight room two thirds of the length, and a platform all round.
//  The version before it is kept as Notes/Chaska_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 72, 0, 20.5, 13.6, 0.55, 1, 3, 0]];
wins   = [[2.5, 0, 2.8, 5.8, 4], [2.5, 1, 2.8, 5.8, 4], [18.25, 0, 2.8, 5.8, 4], [6.15, 2, 2.8, 5.8, 4], [14.35, 2, 2.8, 5.8, 4], [10.25, 3, 4, 2, 8]];
doors  = [[9.5, 0, 3.2, 7.2, 0], [9.5, 1, 3.2, 7.2, 0], [37.44, 0, 6.5, 7.6, 2], [37.44, 1, 6.5, 7.6, 2], [60.48, 0, 6.5, 7.6, 2], [60.48, 1, 6.5, 7.6, 2]];
bays   = [[17, 1, 8, 2.5]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 10.25, 22.44]], plat = [-8, 88, 12, 0.6], rooms = [[0, 12.5, 0], [12.5, 11.5, 1], [24, 48, 3]]);
