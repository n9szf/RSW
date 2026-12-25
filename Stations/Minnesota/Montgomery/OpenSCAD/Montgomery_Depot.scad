// =====================================================================
//  MILWAUKEE ROAD - MONTGOMERY, MN DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 007 (1928 or later): one storey, with a bay on the track (south) side toward the east end.
//  The version before it is kept as Notes/Montgomery_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
blocks = [[0, 86, 0, 23, 14.85, 0.55, 0, 6.7, 0]];
wins   = [[4.8, 0, 2.8, 5.8, 4], [12, 0, 2.8, 5.8, 4], [4.8, 1, 2.8, 5.8, 4], [12, 1, 2.8, 5.8, 4], [30, 0, 2.8, 5.8, 4], [6.9, 2, 2.8, 5.8, 4], [16.1, 2, 2.8, 5.8, 4], [11.5, 3, 4, 2, 8]];
doors  = [[18.24, 0, 3.2, 7.2, 0], [18.24, 1, 3.2, 7.2, 0], [50, 0, 6.5, 7.6, 2], [50, 1, 6.5, 7.6, 2], [74, 0, 6.5, 7.6, 2], [74, 1, 6.5, 7.6, 2]];
bays   = [[30, 1, 12, 4]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[36, 11.5, 24.38]], plat = [-8, 102, 12, 0.6], rooms = [[0, 24, 0], [24, 12, 1], [36, 50, 3]]);
