// =====================================================================
//  MILWAUKEE ROAD - WINIFRED, MT DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1916: one storey, 14 ft to the eaves, named "Freight & Passenger Depot", with the bay on the track (east) side toward the south end.
//  The version before it is kept as Notes/Winifred_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 90, 0, 24, 15.8, 0.48, 1, 3, 0]];
wins   = [[64, 0, 2.8, 5.8, 4], [80.5, 0, 2.8, 5.8, 4], [86.2, 0, 2.8, 5.8, 4], [80.5, 1, 2.8, 5.8, 4], [86.2, 1, 2.8, 5.8, 4], [12, 2, 4, 2, 8], [7.2, 3, 2.8, 5.8, 4], [16.8, 3, 2.8, 5.8, 4]];
doors  = [[15.96, 0, 6.5, 7.6, 2], [15.96, 1, 6.5, 7.6, 2], [43.32, 0, 6.5, 7.6, 2], [43.32, 1, 6.5, 7.6, 2], [75.56, 0, 3.2, 7.2, 0], [75.56, 1, 3.2, 7.2, 0]];
bays   = [[64, 1, 14, 3.4]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[71, 12, 24.71]], plat = [-8, 106, 12, 0.6], rooms = [[0, 57, 3], [57, 14, 1], [71, 19, 0]]);
