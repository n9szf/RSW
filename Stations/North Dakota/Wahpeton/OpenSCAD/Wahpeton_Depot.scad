// =====================================================================
//  MILWAUKEE ROAD - WAHPETON, ND DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, edition 007: one storey, no bay drawn, a brick platform along the track (west) side and round the south end.
//  The version before it is kept as Notes/Wahpeton_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 100, 0, 24, 13.3, 0.6, 1, 3, 0]];
wins   = [[6, 0, 2.8, 5.8, 4], [15, 0, 2.8, 5.8, 4], [6, 1, 2.8, 5.8, 4], [15, 1, 2.8, 5.8, 4], [36, 0, 2.8, 5.8, 4], [33.36, 1, 2.8, 5.8, 4], [38.64, 1, 2.8, 5.8, 4], [7.2, 2, 2.8, 5.8, 4], [16.8, 2, 2.8, 5.8, 4], [12, 3, 4, 2, 8]];
doors  = [[22.8, 0, 3.2, 7.2, 0], [22.8, 1, 3.2, 7.2, 0], [58.24, 0, 6.5, 7.6, 2], [58.24, 1, 6.5, 7.6, 2], [86.08, 0, 6.5, 7.6, 2], [86.08, 1, 6.5, 7.6, 2]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[42, 12, 23.7]], plat = [-8, 116, 12, 0.6], rooms = [[0, 30, 0], [30, 12, 1], [42, 58, 3]]);
