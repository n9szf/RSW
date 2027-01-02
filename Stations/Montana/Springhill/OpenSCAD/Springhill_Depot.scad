// =====================================================================
//  MILWAUKEE ROAD - SPRINGHILL, MT FRAME COMBINATION DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2027-01-01.
//  EVIDENCE: Milwaukee Road public timetables, station index 1953 (company); Wikipedia - Springhill, Montana (web); SAH Archipedia - Menard Grain Elevator (web, for the branch)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (36 x 20 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 36, 0, 20, 11, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[4, 0, 2.8, 5.5, 3.5], [3, 1, 2.8, 5.5, 3.5], [10.0, 2, 2.8, 5.5, 3.5], [11, 0, 2.8, 5.5, 3.5], [10.0, 3, 2.4, 3, 4.5]];
doors  = [[10, 1, 3.2, 7, 0], [3, 0, 3.2, 7, 0], [29, 1, 6, 8, 2], [29, 0, 6, 8, 2]];
bays   = [[17.0, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[13, 10.0, 18]],
      plat  = [-6, 48, 10, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 10, 1], [22, 14, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
