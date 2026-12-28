// =====================================================================
//  MILWAUKEE ROAD - FRANKSVILLE, WI DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-27.
//  EVIDENCE: Milwaukee Road public timetable, station index 1953 (company); Wikipedia - Franksville, Wisconsin (web); Village of Caledonia - History page (web)
//  No plan or photograph found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (44 x 22 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 44, 0, 22, 12.5, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[7.2, 0, 2.8, 5.5, 3.5], [7.2, 1, 2.8, 5.5, 3.5], [11.0, 2, 2.8, 5.5, 3.5], [17.5, 0, 2.8, 5.5, 3.5], [11.0, 3, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [31.9, 1, 6, 8, 2], [31.9, 0, 6, 8, 2]];
bays   = [[17.5, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[13.8, 11.0, 19.5]],
      plat  = [-6, 56, 10, 0.6],
      main  = 0, rooms = [[0, 13, 0], [13, 9, 1], [22, 22, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
