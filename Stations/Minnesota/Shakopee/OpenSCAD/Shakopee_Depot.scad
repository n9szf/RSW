// =====================================================================
//  MILWAUKEE ROAD - SHAKOPEE, MN DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 005: one storey, brick, 10 ft walls, eaves about 5 ft deep all round, the Milwaukee track on the north side and the Omaha Road on the south; from the west the rooms are baggage room, office and one long waiting room.
//  The version before it is kept as Notes/Shakopee_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
BRK_WALLS = [0, 2]; BRK_STEP = 9; BRK_MAX = 3.2;
blocks = [[0, 91, 0, 25.5, 12.4, 0.5, 0, 4.7, 2]];
wins   = [[32.4, 0, 2.8, 5.15, 4], [46.38, 0, 2.8, 5.15, 4], [65.65, 0, 2.8, 5.15, 4], [75.79, 0, 2.8, 5.15, 4], [84.92, 0, 2.8, 5.15, 4], [46.38, 1, 2.8, 5.15, 4], [65.65, 1, 2.8, 5.15, 4], [75.79, 1, 2.8, 5.15, 4], [84.92, 1, 2.8, 5.15, 4], [12.75, 2, 4, 2, 7.25], [7.65, 3, 2.8, 5.15, 4], [17.85, 3, 2.8, 5.15, 4]];
doors  = [[12.25, 0, 6.5, 7.6, 2], [12.25, 1, 6.5, 7.6, 2], [52.47, 0, 3.2, 7.2, 0], [52.47, 1, 3.2, 7.2, 0]];
bays   = [[32.4, 1, 15.8, 1.8]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[40.3, 12.75, 21.97]], plat = [-8, 107, 12, 0.6], rooms = [[0, 24.5, 2], [24.5, 15.8, 1], [40.3, 50.7, 0]]);
