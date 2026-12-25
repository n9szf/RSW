// =====================================================================
//  MILWAUKEE ROAD - NORTH BEND, WA DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1911: one storey, 12 ft walls, with a waiting room 20 ft long at the west end, an office with a bay 5 ft deep on the track side, and a freight room 25 ft long; the rooms are named on the map.
//  The version before it is kept as Notes/North_Bend_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 5;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 56.4, 0, 22.5, 14.5, 0.5, 1, 5, 0]];
wins   = [[4.2, 0, 2.8, 5.8, 4], [10.5, 0, 2.8, 5.8, 4], [4.2, 1, 2.8, 5.8, 4], [10.5, 1, 2.8, 5.8, 4], [26.5, 0, 2.8, 5.8, 4], [6.75, 2, 2.8, 5.8, 4], [15.75, 2, 2.8, 5.8, 4], [11.25, 3, 4, 2, 8]];
doors  = [[15.96, 0, 3.2, 7.2, 0], [15.96, 1, 3.2, 7.2, 0], [44.2, 0, 6.5, 7.6, 2], [44.2, 1, 6.5, 7.6, 2]];
bays   = [[26.5, 1, 10.8, 5]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[32, 11.25, 23.32]], plat = [-8, 72.4, 12, 0.6], rooms = [[0, 21, 0], [21, 11, 1], [32, 24.4, 3]]);
