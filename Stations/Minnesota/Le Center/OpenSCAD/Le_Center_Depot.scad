// =====================================================================
//  MILWAUKEE ROAD - LE CENTER, MN DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1911 (as Le Sueur Center): one storey, named "Passenger & Freight Depot", with a small bay on the track side nearer the west end and eaves about 5 ft deep all round.
//  The version before it is kept as Notes/Le_Center_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 5;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 97.5, 0, 22.5, 14, 0.6, 1, 5, 0]];
wins   = [[66.5, 0, 2.8, 5.8, 4], [85.25, 0, 2.8, 5.8, 4], [92.6, 0, 2.8, 5.8, 4], [85.25, 1, 2.8, 5.8, 4], [92.6, 1, 2.8, 5.8, 4], [11.25, 2, 4, 2, 8], [6.75, 3, 2.8, 5.8, 4], [15.75, 3, 2.8, 5.8, 4]];
doors  = [[16.8, 0, 6.5, 7.6, 2], [16.8, 1, 6.5, 7.6, 2], [45.6, 0, 6.5, 7.6, 2], [45.6, 1, 6.5, 7.6, 2], [78.88, 0, 3.2, 7.2, 0], [78.88, 1, 3.2, 7.2, 0]];
bays   = [[66.5, 1, 11.4, 3]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[73, 11.25, 23.95]], plat = [-8, 113.5, 12, 0.6], rooms = [[0, 60, 3], [60, 13, 1], [73, 24.5, 0]]);
