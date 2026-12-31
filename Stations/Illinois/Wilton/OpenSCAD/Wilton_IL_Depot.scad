// =====================================================================
//  MILWAUKEE ROAD - WILTON, IL DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-30.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1943, 1953 (company); Blackhawk Railway Historical Society - The Railroads of Will County, Milwaukee Road (CM&G) (web); Towns and Nature blog - Wilton, IL grain elevator, 13 Feb 2020 (web); Wikipedia - Wilton Center, Illinois (web)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (30 x 16 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 30, 0, 16, 11, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[4.5, 0, 2.8, 5.5, 3.5], [2.6999999999999997, 1, 2.8, 5.5, 3.5], [8.0, 2, 2.8, 5.5, 3.5], [13.0, 0, 2.8, 5.5, 3.5], [13.0, 1, 2.8, 5.5, 3.5], [8.0, 3, 2.4, 3, 4.5]];
doors  = [[6.75, 1, 3.2, 7, 0], [3, 0, 3.2, 7, 0], [23.5, 1, 6, 8, 2], [23.5, 0, 6, 8, 2]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[8.5, 8.0, 18]],
      plat  = [-6, 42, 10, 0.6],
      main  = 0, rooms = [[0, 9, 0], [9, 8, 1], [17, 13, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
