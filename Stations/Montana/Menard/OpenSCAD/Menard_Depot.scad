// =====================================================================
//  MILWAUKEE ROAD - MENARD, MT FRAME COMBINATION DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2027-01-01.
//  EVIDENCE: Milwaukee Road public timetables, station index 1953 (company); SAH Archipedia - Menard Grain Elevator (web); r67northern.blogspot.com - The Turn South to the Branchline, 2015 (web)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (48 x 24 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 48, 0, 24, 11, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[5, 0, 2.8, 5.5, 3.5], [4, 1, 2.8, 5.5, 3.5], [12.0, 2, 2.8, 5.5, 3.5], [14, 0, 2.8, 5.5, 3.5], [12.0, 3, 2.4, 3, 4.5]];
doors  = [[13, 1, 3.2, 7, 0], [4, 0, 3.2, 7, 0], [37, 1, 6, 8, 2], [37, 0, 6, 8, 2]];
bays   = [[21.0, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[17, 12.0, 18]],
      plat  = [-6, 60, 10, 0.6],
      main  = 0, rooms = [[0, 16, 0], [16, 10, 1], [26, 22, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
