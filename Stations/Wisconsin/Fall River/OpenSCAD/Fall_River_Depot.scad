// =====================================================================
//  MILWAUKEE ROAD - FALL RIVER, WI DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 004 (corrected to the 1940s): one storey with a bay in the middle of the track side and eaves about 6 ft deep all round.
//  The version before it is kept as Notes/Fall_River_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 5;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 59, 0, 24, 14.3, 0.5, 1, 6, 0]];
wins   = [[4.6, 0, 2.8, 5.8, 4], [11.5, 0, 2.8, 5.8, 4], [4.6, 1, 2.8, 5.8, 4], [11.5, 1, 2.8, 5.8, 4], [29.5, 0, 2.8, 5.8, 4], [7.2, 2, 2.8, 5.8, 4], [16.8, 2, 2.8, 5.8, 4], [12, 3, 4, 2, 8]];
doors  = [[17.48, 0, 3.2, 7.2, 0], [17.48, 1, 3.2, 7.2, 0], [47.5, 0, 6.5, 7.6, 2], [47.5, 1, 6.5, 7.6, 2]];
bays   = [[29.5, 1, 14, 3.4]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[36, 12, 23.5]], plat = [-8, 75, 12, 0.6], rooms = [[0, 23, 0], [23, 13, 1], [36, 23, 3]]);
