// =====================================================================
//  MILWAUKEE ROAD - UNION GROVE, WI DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 005 (1928 or later): one storey, named "Passenger Station", with a bay on the track (north) side toward the east end and eaves about 3.5 ft deep.
//  The version before it is kept as Notes/Union_Grove_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
blocks = [[0, 82, 0, 21.5, 14.8, 0.48, 0, 3.5, 0]];
wins   = [[35.2, 0, 2.8, 5.8, 4], [43, 0, 2.8, 5.8, 4], [35.2, 1, 2.8, 5.8, 4], [43, 1, 2.8, 5.8, 4], [62, 0, 2.8, 5.8, 4], [10.75, 2, 4, 2, 8], [10.75, 3, 4, 2, 8]];
doors  = [[15, 0, 6.5, 7.6, 2], [15, 1, 6.5, 7.6, 2], [49.76, 0, 3.2, 7.2, 0], [49.76, 1, 3.2, 7.2, 0], [75, 0, 5, 7.6, 2], [75, 1, 5, 7.6, 2]];
bays   = [[62, 1, 12, 3.5]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[68, 10.75, 23.16]], plat = [-8, 98, 12, 0.6], rooms = [[0, 30, 3], [30, 26, 0], [56, 12, 1], [68, 14, 2]]);
