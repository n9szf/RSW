// =====================================================================
//  MILWAUKEE ROAD - HARVARD, ID DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-29.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1943 (company); University of Idaho Library, Ott Collection, ott944 "Looking east at Harvard" (about 1906, WI&M depot and grain warehouse) (web); University of Idaho Library, Potlatch Historical Society Collection, phs1925 "Harvard Depot" (web); City of Potlatch - regional information (web); Wikipedia - Harvard, Idaho (web)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (30 x 18 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 30, 0, 18, 11.5, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[6.0, 0, 2.8, 5.5, 3.5], [6.0, 1, 2.8, 5.5, 3.5], [12.0, 0, 2.8, 5.5, 3.5], [9.0, 2, 2.8, 5.5, 3.5], [9.0, 3, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [22.5, 1, 6, 8, 2], [22.5, 0, 6, 8, 2]];
bays   = [[12.0, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[9.0, 9.0, 18.5]],
      plat  = [-6, 42, 10, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 8, 1], [20, 10, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
