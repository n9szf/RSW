// =====================================================================
//  MILWAUKEE ROAD - CRAGIN, IL DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-23.
//  EVIDENCE: Encyclopedia of Chicago - Belmont Cragin (book / web)
//  ESTIMATE: every size, the window and door places, the rooms, the colours (no plan or colour photo found).
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 1;
blocks = [[0, 40, 0, 20, 12, 0.6, 0, 3, 0]];
wins   = [[23.0, 1, 2.8, 5.5, 4.0], [23.0, 0, 2.8, 5.5, 4.0], [36.0, 1, 2.8, 5.5, 4.0], [36.0, 0, 2.8, 5.5, 4.0], [10.0, 2, 2.8, 5.5, 4.0], [10.0, 3, 2.8, 5.5, 4.0]];
doors  = [[6, 1, 3.2, 7, 0], [6, 0, 3.2, 7, 0], [28, 1, 3.2, 7, 0], [28, 0, 3.2, 7, 0]];
bays   = [[18, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[20, 10.0, 21]],
      plat  = [-6, 52, 10, 0.6],
      main  = 0, rooms = [[0, 14, 0], [14, 10, 1], [24, 16, 2]]);
x_band(blocks, wins, doors, bays, 3.4);
