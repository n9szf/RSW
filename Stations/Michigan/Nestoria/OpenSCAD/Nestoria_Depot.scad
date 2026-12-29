// =====================================================================
//  MILWAUKEE ROAD - NESTORIA, MI DEPOT (DSS&A station)
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-28.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1943, 1953 (company); michiganrailroads.com - Station: Nestoria, MI (web); Wikipedia - Nestoria, Michigan (web); michiganrailroads.com - Station: Nestoria, MI (web)
//  No plan or photograph of the depot found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (50 x 22 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 50, 0, 22, 11.5, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[9.3, 0, 2.8, 5.5, 3.5], [9.3, 1, 2.8, 5.5, 3.5], [19.0, 0, 2.8, 5.5, 3.5], [11.0, 2, 2.8, 5.5, 3.5], [11.0, 3, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [29.0, 1, 5, 8, 2], [29.0, 0, 5, 8, 2], [42.0, 1, 6, 8, 2], [42.0, 0, 6, 8, 2]];
bays   = [[19.0, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[14, 11.0, 18.5]],
      plat  = [-6, 62, 10, 0.6],
      main  = 0, rooms = [[0, 14, 0], [14, 10, 1], [24, 10, 2], [34, 16, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
