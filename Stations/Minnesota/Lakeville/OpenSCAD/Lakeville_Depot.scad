// =====================================================================
//  MILWAUKEE ROAD - LAKEVILLE, MN DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 006: one storey, a wide shallow bay in the middle of the track (north) side and a wood platform in front.
//  The version before it is kept as Notes/Lakeville_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
blocks = [[0, 44, 0, 22, 14.8, 0.48, 0, 6.2, 0]];
wins   = [[2.8, 0, 2.8, 5.8, 4], [2.8, 1, 2.8, 5.8, 4], [22, 0, 2.8, 5.8, 4], [6.6, 2, 2.8, 5.8, 4], [15.4, 2, 2.8, 5.8, 4], [11, 3, 4, 2, 8]];
doors  = [[10.64, 0, 3.2, 7.2, 0], [10.64, 1, 3.2, 7.2, 0], [37, 0, 5, 7.6, 2], [37, 1, 5, 7.6, 2]];
bays   = [[22, 1, 16, 3]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[30, 11, 23.28]], plat = [-8, 60, 12, 0.6], rooms = [[0, 14, 0], [14, 16, 1], [30, 14, 3]]);
