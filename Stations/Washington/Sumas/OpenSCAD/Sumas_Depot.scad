// =====================================================================
//  MILWAUKEE ROAD - SUMAS, WA DEPOT
//  Rib Side Works.  REV 2, 24 Dec 2026 (tune-up).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: Sanborn fire insurance map, 1932: one storey, named "Chicago Milwaukee & St. Paul R.R. Depot", with a waiting room 24 ft long at the north end, an office with a splayed bay on the track side, and a freight house 69 ft long.
//  The version before it is kept as Notes/Sumas_Depot_rev1.scad.
//  ESTIMATE: roof shape, wall height unless given above, every door and window, room lengths the map does not name, and colours.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
// COLOURS: Milwaukee Road default (no colour evidence)
SCALE = 29;
include <../../../_common/rsw_depot.scad>
GABLE_OUT = 3;   // the roof runs past the end walls as far as the eaves do (map) or by usual practice
blocks = [[0, 114, 0, 24, 13.3, 0.6, 1, 3, 0]];
wins   = [[79.5, 0, 2.8, 5.8, 4], [102, 0, 2.8, 5.8, 4], [109.2, 0, 2.8, 5.8, 4], [102, 1, 2.8, 5.8, 4], [109.2, 1, 2.8, 5.8, 4], [12, 2, 4, 2, 8], [7.2, 3, 2.8, 5.8, 4], [16.8, 3, 2.8, 5.8, 4]];
doors  = [[19.32, 0, 6.5, 7.6, 2], [19.32, 1, 6.5, 7.6, 2], [52.44, 0, 6.5, 7.6, 2], [52.44, 1, 6.5, 7.6, 2], [95.76, 0, 3.2, 7.2, 0], [95.76, 1, 3.2, 7.2, 0]];
bays   = [[83.5, 1, 13, 2.8]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[90, 12, 23.7]], plat = [-8, 130, 12, 0.6], rooms = [[0, 69, 3], [69, 21, 1], [90, 24, 0]]);
