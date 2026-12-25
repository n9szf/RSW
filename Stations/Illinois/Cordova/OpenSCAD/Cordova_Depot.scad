// =====================================================================
//  MILWAUKEE ROAD - CORDOVA, IL DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1906: one storey with eaves about 5 ft deep all round, no bay drawn, a plank platform at the south-east end, and tracks on both sides.
//  The version before it is kept as Notes/Cordova_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 5;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 75, 0, 24, 14.3, 0.5, 1, 5, 0]];
wins   = [[41, 0, 2.8, 5.8, 4], [38.36, 1, 2.8, 5.8, 4], [43.64, 1, 2.8, 5.8, 4], [61, 0, 2.8, 5.8, 4], [69.4, 0, 2.8, 5.8, 4], [61, 1, 2.8, 5.8, 4], [69.4, 1, 2.8, 5.8, 4], [12, 2, 4, 2, 8], [7.2, 3, 2.8, 5.8, 4], [16.8, 3, 2.8, 5.8, 4]];
doors  = [[17.5, 0, 6.5, 7.6, 2], [17.5, 1, 6.5, 7.6, 2], [53.72, 0, 3.2, 7.2, 0], [53.72, 1, 3.2, 7.2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[47, 12, 23.5]], plat = [-8, 91, 12, 0.6], rooms = [[0, 35, 3], [35, 12, 1], [47, 28, 0]]);
