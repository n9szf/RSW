// =====================================================================
//  MILWAUKEE ROAD - CALLIOPE, IA DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-28.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1910, 1943 (company); Hawarden Historical Society - Calliope (web); Wikipedia - Calliope, Iowa (web); Hawarden Historical Society - Calliope (web)
//  No plan or photograph of the depot found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (28 x 16 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 28, 0, 16, 11.5, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[5.0, 0, 2.8, 5.5, 3.5], [5.0, 1, 2.8, 5.5, 3.5], [13.0, 0, 2.8, 5.5, 3.5], [8.0, 2, 2.8, 5.5, 3.5], [8.0, 3, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [22.0, 1, 6, 8, 2], [22.0, 0, 6, 8, 2]];
bays   = [[13.0, 1, 5, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[10, 8.0, 18.5]],
      plat  = [-6, 40, 10, 0.6],
      main  = 0, rooms = [[0, 10, 0], [10, 6, 1], [16, 12, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
