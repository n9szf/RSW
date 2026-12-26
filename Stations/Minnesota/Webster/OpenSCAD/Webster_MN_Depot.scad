// =====================================================================
//  MILWAUKEE ROAD - WEBSTER, MN DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-25.
//  EVIDENCE: MPL MilwRoad 6193 - Passenger Station, Webster, Minn., 1916 (company drawing, catalogue only, not opened); Milwaukee Road public timetables, station indexes 1910, 1943, 1953 (company); west2k.com Minnesota railroad stations - Rice and Dakota Counties (web); Wikipedia - Webster Township, Minnesota (web)
//  ESTIMATE: every size, the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 44, 0, 22, 13, 0.55, 1, 2.5, 0]];   // ESTIMATE
wins   = [[7.2, 0, 2.8, 5.5, 3.5], [7.2, 1, 2.8, 5.5, 3.5], [11.0, 2, 2.8, 5.5, 3.5], [17.0, 0, 2.8, 5.5, 3.5], [41.5, 1, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [32.5, 1, 6, 8, 2], [32.5, 0, 6, 8, 2]];
bays   = [[17.0, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[13.8, 11.0, 21.6]],
      plat  = [-6, 56, 10, 0.6],
      main  = 0, rooms = [[0, 13, 0], [13, 8, 1], [21, 23, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
