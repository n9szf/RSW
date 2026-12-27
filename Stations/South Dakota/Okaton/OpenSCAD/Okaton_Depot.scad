// =====================================================================
//  MILWAUKEE ROAD - OKATON, SD DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-26.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1943, 1953 (company); Wikipedia - Okaton, South Dakota (web); Legends of America - Okaton (web)
//  No plan or photograph found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (48 x 24 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 48, 0, 24, 13, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[6.6, 0, 2.8, 5.5, 3.5], [6.6, 1, 2.8, 5.5, 3.5], [12.0, 2, 2.8, 5.5, 3.5], [16.5, 0, 2.8, 5.5, 3.5], [12.0, 3, 2.4, 3, 4.5], [25.2, 0, 2.8, 5.5, 3.5], [29.4, 1, 2.8, 5.5, 3.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [40.5, 1, 6, 8, 2], [40.5, 0, 6, 8, 2], [30.0, 0, 3, 7, 0]];
bays   = [[16.5, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[12.8, 12.0, 20.5]],
      plat  = [-6, 60, 10, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 9, 1], [21, 12, 5], [33, 15, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
