// =====================================================================
//  MILWAUKEE ROAD - HELTONVILLE, IN DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-30.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1943 (company); Wikipedia - Heltonville, Indiana (web); Industrial Scenery blog - Milwaukee's Chicago, Terre Haute & Southeastern, 6 Sep 2015 (web)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (40 x 18 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 40, 0, 18, 11, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[7.0, 0, 2.8, 5.5, 3.5], [4.2, 1, 2.8, 5.5, 3.5], [9.0, 2, 2.8, 5.5, 3.5], [18.5, 0, 2.8, 5.5, 3.5], [9.0, 3, 2.4, 3, 4.5]];
doors  = [[10.5, 1, 3.2, 7, 0], [3, 0, 3.2, 7, 0], [31.5, 1, 6, 8, 2], [31.5, 0, 6, 8, 2]];
bays   = [[18.5, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[13.5, 9.0, 18]],
      plat  = [-6, 52, 10, 0.6],
      main  = 0, rooms = [[0, 14, 0], [14, 9, 1], [23, 17, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
