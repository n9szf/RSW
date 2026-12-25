// =====================================================================
//  MILWAUKEE ROAD - ODON, IN DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1913: one storey, long and narrow, named "Freight & Passenger Depot", with a bay on the track (east) side toward the north end, eaves about 4 ft deep and a brick platform.
//  The version before it is kept as Notes/Odon_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 4;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 97, 0, 18, 13.4, 0.55, 1, 4, 0]];
wins   = [[4.2, 0, 2.8, 5.8, 4], [10.5, 0, 2.8, 5.8, 4], [4.2, 1, 2.8, 5.8, 4], [10.5, 1, 2.8, 5.8, 4], [27.5, 0, 2.8, 5.8, 4], [5.4, 2, 2.8, 5.8, 4], [12.6, 2, 2.8, 5.8, 4], [9, 3, 4, 2, 8]];
doors  = [[15.96, 0, 3.2, 7.2, 0], [15.96, 1, 3.2, 7.2, 0], [51.64, 0, 6.5, 7.6, 2], [51.64, 1, 6.5, 7.6, 2], [81.88, 0, 6.5, 7.6, 2], [81.88, 1, 6.5, 7.6, 2]];
bays   = [[27.6, 1, 13, 3.4]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[34, 9, 21.55]], plat = [-8, 113, 12, 0.6], rooms = [[0, 21, 0], [21, 13, 1], [34, 63, 3]]);
