// =====================================================================
//  MILWAUKEE ROAD - FREEBORN, MN DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-24.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1910, 1943, 1953 (company); west2k.com Minnesota railroad stations - Freeborn County (web); Wikipedia - Freeborn, Minnesota (web)
//  ESTIMATE: every size, the window and door places, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 40, 0, 20, 12, 0.55, 1, 3, 0]];
wins   = [[7.0, 0, 2.8, 5.5, 3.5], [7.0, 1, 2.8, 5.5, 3.5], [10.0, 2, 2.8, 5.5, 3.5]];
doors  = [[3.5, 1, 3.2, 7, 0], [3.5, 0, 3.2, 7, 0], [31.5, 1, 6, 8, 2], [31.5, 0, 6, 8, 2]];
bays   = [[18.5, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[18.5, 10.0, 24.0]],
      plat  = [-6, 52, 10, 0.6],
      main  = 0, rooms = [[0, 14, 0], [14, 9, 1], [23, 17, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
