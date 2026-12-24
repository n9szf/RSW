// =====================================================================
//  MILWAUKEE ROAD - IXONIA, WI DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-23.
//  EVIDENCE: Town of Ixonia - history page (townofixonia.wi.gov) (web)
//  ESTIMATE: every size, the window and door places, the rooms, the colours (no plan or colour photo found).
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 46, 0, 22, 12.5, 0.55, 1, 3, 0]];
wins   = [[42.5, 1, 2.8, 5.5, 4.0], [42.5, 0, 2.8, 5.5, 4.0], [11.0, 2, 2.8, 5.5, 4.0], [11.0, 3, 2.8, 5.5, 4.0]];
doors  = [[7, 1, 3.2, 7, 0], [7, 0, 3.2, 7, 0], [28, 1, 3.2, 7, 0], [28, 0, 3.2, 7, 0], [38, 1, 6, 8, 2], [38, 0, 6, 8, 2]];
bays   = [[20, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[22, 11.0, 21.5]],
      plat  = [-6, 58, 10, 0.6],
      main  = 0, rooms = [[0, 15, 0], [15, 10, 1], [25, 21, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
