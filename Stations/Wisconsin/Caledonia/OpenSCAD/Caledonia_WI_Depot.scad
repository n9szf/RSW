// =====================================================================
//  MILWAUKEE ROAD - CALEDONIA, WI DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-27.
//  EVIDENCE: Milwaukee Road public timetable, station index 1943 (company); Village of Caledonia - History page (web); RailPictures.Net photo 587271, Milwaukee Road depot at Caledonia (the moved Sturtevant depot), 2010 (web)
//  No plan or photograph found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (36 x 18 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 36, 0, 18, 11.5, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[6.6, 0, 2.8, 5.5, 3.5], [6.6, 1, 2.8, 5.5, 3.5], [9.0, 2, 2.8, 5.5, 3.5], [16.0, 0, 2.8, 5.5, 3.5], [9.0, 3, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [27.2, 1, 6, 8, 2], [27.2, 0, 6, 8, 2]];
bays   = [[16.0, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[12.8, 9.0, 18.5]],
      plat  = [-6, 48, 10, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 8, 1], [20, 16, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
