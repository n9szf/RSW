// =====================================================================
//  MILWAUKEE ROAD - MEDINAH, IL DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-23.
//  EVIDENCE: Wikipedia - Medinah, Illinois; Medinah station (web)
//  ESTIMATE: every size, the window and door places, the rooms, the colours (no plan or colour photo found).
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 36, 0, 18, 11, 0.55, 1, 3, 0]];
wins   = [[29.5, 1, 2.8, 5.5, 4.0], [29.5, 0, 2.8, 5.5, 4.0], [9.0, 2, 2.8, 5.5, 4.0], [9.0, 3, 2.8, 5.5, 4.0]];
doors  = [[6, 1, 3.2, 7, 0], [6, 0, 3.2, 7, 0], [24, 1, 3.2, 7, 0], [24, 0, 3.2, 7, 0]];
bays   = [[15, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[17, 9.0, 20]],
      plat  = [-6, 48, 10, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 8, 1], [20, 16, 2]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
