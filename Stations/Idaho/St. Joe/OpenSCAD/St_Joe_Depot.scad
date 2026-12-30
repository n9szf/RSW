// =====================================================================
//  MILWAUKEE ROAD - ST. JOE, ID DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-29.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1953 (company); Spokesman-Review, "Fast times on the swiftwater", 30 July 1995 (web); Wikipedia - Saint Joe, Idaho (web)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (20 x 12 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 20, 0, 12, 11.5, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[10.0, 0, 2.8, 5.5, 3.5], [10.0, 1, 2.8, 5.5, 3.5], [6.0, 2, 2.8, 5.5, 3.5], [6.0, 3, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [17.0, 0, 3.0, 7, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[8.0, 6.0, 18.5]],
      plat  = [-6, 32, 10, 0.6],
      main  = 0, rooms = [[0, 20, 0]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
