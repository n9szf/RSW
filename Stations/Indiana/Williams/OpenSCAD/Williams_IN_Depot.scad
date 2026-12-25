// =====================================================================
//  MILWAUKEE ROAD - WILLIAMS, IN DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-24.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1943, 1953 (company); Wikipedia - Williams, Lawrence County, Indiana (web); Industrial Scenery blog, Milwaukee's Chicago Terre Haute & Southeastern, comments (web)
//  ESTIMATE: every size, the window and door places, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 34, 0, 16, 12, 0.55, 1, 3, 0]];
wins   = [[5.5, 0, 2.8, 5.5, 3.5], [5.5, 1, 2.8, 5.5, 3.5], [8.0, 2, 2.8, 5.5, 3.5]];
doors  = [[3.5, 1, 3.2, 7, 0], [3.5, 0, 3.2, 7, 0], [26.5, 1, 6, 8, 2], [26.5, 0, 6, 8, 2]];
bays   = [[15.0, 1, 7, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[15.0, 8.0, 21.8]],
      plat  = [-6, 46, 10, 0.6],
      main  = 0, rooms = [[0, 11, 0], [11, 8, 1], [19, 15, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
