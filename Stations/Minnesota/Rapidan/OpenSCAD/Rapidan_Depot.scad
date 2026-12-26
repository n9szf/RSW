// =====================================================================
//  MILWAUKEE ROAD - RAPIDAN, MN DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-25.
//  EVIDENCE: west2k.com Minnesota railroad stations - Blue Earth County, with photograph (web); branchline.uk Minnesota railroad station lists (web); Minnesota Historical Society county and local society directory (web); CBS Minnesota - history of the Rapidan Dam (web)
//  ESTIMATE: every size, the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 40, 0, 20, 13, 0.55, 1, 2.5, 0]];   // ESTIMATE
wins   = [[6.6, 0, 2.8, 5.5, 3.5], [6.6, 1, 2.8, 5.5, 3.5], [10.0, 2, 2.8, 5.5, 3.5], [16.0, 0, 2.8, 5.5, 3.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [30.0, 1, 6, 8, 2], [30.0, 0, 6, 8, 2]];
bays   = [[16.0, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[12.8, 10.0, 21.0]],
      plat  = [-6, 52, 10, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 8, 1], [20, 20, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
