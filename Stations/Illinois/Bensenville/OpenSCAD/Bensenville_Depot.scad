// =====================================================================
//  MILWAUKEE ROAD - BENSENVILLE, IL DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 002 (1928 or later): one storey, named "Passenger Depot", under a hip roof with eaves about 5.5 ft deep, a bay on the track side and a second, wider one on the town side.
//  The version before it is kept as Notes/Bensenville_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
blocks = [[0, 57.6, 0, 20, 14.03, 0.55, 0, 5.5, 0]];
wins   = [[5.4, 0, 2.8, 5.8, 4], [5.4, 1, 2.8, 5.8, 4], [13.5, 1, 2.8, 5.8, 4], [6, 2, 2.8, 5.8, 4], [14, 2, 2.8, 5.8, 4], [10, 3, 4, 2, 8]];
doors  = [[20.52, 1, 3.2, 7.2, 0], [48.3, 0, 6.5, 7.6, 2], [48.3, 1, 6.5, 7.6, 2], [15, 0, 3.2, 7.2, 0]];
bays   = [[33, 1, 10.4, 3.4], [29, 0, 13, 3.8]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[39, 10, 22.72]], plat = [-8, 73.6, 12, 0.6], rooms = [[0, 27, 0], [27, 12, 1], [39, 18.6, 2]]);
