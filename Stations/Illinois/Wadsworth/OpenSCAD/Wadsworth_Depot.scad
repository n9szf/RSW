// =====================================================================
//  MILWAUKEE ROAD - WADSWORTH, IL DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-23.
//  EVIDENCE: Encyclopedia of Chicago - Wadsworth, IL (book / web)
//  ESTIMATE: every size, the window and door places, the rooms, the colours (no plan or colour photo found).
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 44, 0, 20, 12, 0.55, 1, 3, 0]];
wins   = [[10.0, 2, 2.8, 5.5, 4.0], [10.0, 3, 2.8, 5.5, 4.0]];
doors  = [[6, 1, 3.2, 7, 0], [6, 0, 3.2, 7, 0], [27, 1, 3.2, 7, 0], [27, 0, 3.2, 7, 0], [37, 1, 6, 8, 2], [37, 0, 6, 8, 2]];
bays   = [[19, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[21, 10.0, 21]],
      plat  = [-6, 56, 10, 0.6],
      main  = 0, rooms = [[0, 14, 0], [14, 10, 1], [24, 20, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
