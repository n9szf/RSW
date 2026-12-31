// =====================================================================
//  MILWAUKEE ROAD - DAHLGREN, MN DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-30.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1910, 1943 (company); Dakota City Heritage Village - Maps & Online Tour (web); west2k.com - Minnesota railroad depots, Carver County (web); Wikipedia - Dahlgren Township, Carver County, Minnesota (web)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (36 x 16 ft), the window and door places, the bay, the rooms sizes (order from description (waiting room, agent's office, freight room; sizes ESTIMATE)), the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 36, 0, 16, 11, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[6.5, 0, 2.8, 5.5, 3.5], [3.9, 1, 2.8, 5.5, 3.5], [8.0, 2, 2.8, 5.5, 3.5], [17.5, 0, 2.8, 5.5, 3.5], [8.0, 3, 2.4, 3, 4.5]];
doors  = [[9.75, 1, 3.2, 7, 0], [3, 0, 3.2, 7, 0], [29.0, 1, 6, 8, 2], [29.0, 0, 6, 8, 2]];
bays   = [[17.5, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[12.5, 8.0, 18]],
      plat  = [-6, 48, 10, 0.6],
      main  = 0, rooms = [[0, 13, 0], [13, 9, 1], [22, 14, 3]]);   // rooms from description (waiting room, agent's office, freight room; sizes ESTIMATE)
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
