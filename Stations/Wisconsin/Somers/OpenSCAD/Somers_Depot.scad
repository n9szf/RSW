// =====================================================================
//  MILWAUKEE ROAD - SOMERS, WI DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-23.
//  EVIDENCE: Wisconsin Historical Society AHI record 13093, Railroad Depot (second), Somers, surveyed 1975 (government)
//  ESTIMATE: every size, the window and door places, the rooms, the colours (no plan or colour photo found).
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 1;
blocks = [[0, 32, 0, 24, 11.5, 0.6, 0, 2.5, 2]];
wins   = [[12.0, 2, 2.8, 5.5, 4.0], [12.0, 3, 2.8, 5.5, 4.0]];
doors  = [[6, 1, 3.2, 7, 0], [6, 0, 3.2, 7, 0], [26, 1, 6, 8, 2], [26, 0, 6, 8, 2]];
bays   = [[16, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[18, 12.0, 20.5]],
      plat  = [-6, 44, 10, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 9, 1], [21, 11, 2]]);
