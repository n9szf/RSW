// =====================================================================
//  MILWAUKEE ROAD - MAYFAIR, IL DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-28.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1910, 1943, 1953 (company); Wikipedia - Mayfair station (web); Wikipedia - Albany Park, Chicago (web)
//  No plan or photograph of the depot found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (24 x 14 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 24, 0, 14, 11.5, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[12.0, 0, 2.8, 5.5, 3.5], [12.0, 1, 2.8, 5.5, 3.5], [7.0, 2, 2.8, 5.5, 3.5], [7.0, 3, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [21.0, 0, 3.0, 7, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[9.6, 7.0, 18.5]],
      plat  = [-6, 36, 10, 0.6],
      main  = 0, rooms = [[0, 18, 0], [18, 6, 6]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
