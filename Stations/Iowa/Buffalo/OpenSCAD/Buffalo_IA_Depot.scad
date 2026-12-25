// =====================================================================
//  MILWAUKEE ROAD - BUFFALO, IA DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-24.
//  EVIDENCE: Milwaukee Road public timetable, Sep 1910, station index and table 22 (company); RailPictures.Net photo by Dan Tracy, Milwaukee MP15AC switching the Davenport Cement plant at Buffalo, 16 Nov 1982 (web); Wikipedia - Buffalo, Iowa (web)
//  ESTIMATE: every size, the window and door places, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 36, 0, 18, 12, 0.55, 1, 3, 0]];
wins   = [[6.0, 0, 2.8, 5.5, 3.5], [6.0, 1, 2.8, 5.5, 3.5], [9.0, 2, 2.8, 5.5, 3.5]];
doors  = [[3.5, 1, 3.2, 7, 0], [3.5, 0, 3.2, 7, 0], [28.0, 1, 6, 8, 2], [28.0, 0, 6, 8, 2]];
bays   = [[16.0, 1, 7, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[16.0, 9.0, 22.9]],
      plat  = [-6, 48, 10, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 8, 1], [20, 16, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
