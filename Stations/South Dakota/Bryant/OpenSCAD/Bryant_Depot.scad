// =====================================================================
//  MILWAUKEE ROAD - BRYANT, SD DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-24.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1910, 1943, 1953 (company); South Dakota State Historical Society, South Dakota's Railroads (state survey), timeline of abandonments (government); Wikipedia - Bryant, South Dakota (web)
//  ESTIMATE: every size, the window and door places, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 52, 0, 22, 12, 0.5, 0, 3, 0]];
wins   = [[8.0, 0, 2.8, 5.5, 3.5], [8.0, 1, 2.8, 5.5, 3.5], [11.0, 2, 2.8, 5.5, 3.5]];
doors  = [[3.5, 1, 3.2, 7, 0], [3.5, 0, 3.2, 7, 0], [43.0, 1, 6, 8, 2], [43.0, 0, 6, 8, 2], [30.0, 1, 5, 8, 1]];
bays   = [[21.0, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[21.0, 11.0, 25.1]],
      plat  = [-6, 64, 10, 0.6],
      main  = 0, rooms = [[0, 16, 0], [16, 10, 1], [26, 8, 2], [34, 18, 3]]);   // rooms ESTIMATE
x_band(blocks, wins, doors, bays, 3.4);
