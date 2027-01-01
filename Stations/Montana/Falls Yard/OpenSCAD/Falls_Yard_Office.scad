// =====================================================================
//  MILWAUKEE ROAD - FALLS YARD, MT YARD OFFICE
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-31.
//  EVIDENCE: Milwaukee Road public timetables, station index 1953 (company); railroad.net forum - Great Falls lines (web); Wikipedia - Great Falls, Montana (web)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (18 x 20 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 1.5;
blocks = [[0, 20, 0, 18, 10, 0.5, 1, 1.5, 0]];   // ESTIMATE
wins   = [[5, 1, 2.8, 5, 3], [15, 1, 2.8, 5, 3], [10, 0, 2.8, 5, 3], [9, 2, 2.8, 5, 3], [9, 3, 2.8, 5, 3]];
doors  = [[4, 0, 3.2, 7, 0], [10, 1, 3.2, 7, 0]];
depot(blocks = blocks, wins = wins, doors = doors, chims = [[12, 9, 15]],
      plat = [-4, 28, 8, 0.4], main = 0, rooms = [[0, 20, 1]]);   // yard office - ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, [], 3.2);
