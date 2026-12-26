// =====================================================================
//  MILWAUKEE ROAD - INGOMAR, MT DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-25.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1910, 1943, 1953 (company); NRHP nomination - Vananda Historic District 1990 (government); Montana Historic Landscape - Ingomar (web); RailPictures.net 624277, Alan Freed, Aug 1980 (web); Wikipedia - Ingomar, Montana (web)
//  ESTIMATE: every size, the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 48, 0, 24, 13, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[7.7, 0, 2.8, 5.5, 3.5], [7.7, 1, 2.8, 5.5, 3.5], [12.0, 2, 2.8, 5.5, 3.5], [18.5, 0, 2.8, 5.5, 3.5], [45.5, 1, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [35.5, 1, 6, 8, 2], [35.5, 0, 6, 8, 2]];
bays   = [[18.5, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[14.8, 12.0, 21.5]],
      plat  = [-6, 60, 10, 0.6],
      main  = 0, rooms = [[0, 14, 0], [14, 9, 1], [23, 25, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
