// =====================================================================
//  MILWAUKEE ROAD - POTLATCH, ID DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-29.
//  EVIDENCE: Milwaukee Road public timetables, station indexes 1943 (company); Idaho Transportation Department, "Idaho National Transporter", 7 May 2010 - Potlatch depot (government, web); University of Idaho Library, Latah County Historic Places, site 49-50 Potlatch Railway Depot and Museum (web); Wikipedia - Washington, Idaho and Montana Railway (web)
//  No plan found; Research Library (R:) not reachable tonight.
//  ESTIMATE: every size (64 x 24 ft), the window and door places, the bay, the rooms, the colours.
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 64, 0, 24, 11.5, 0.5, 1, 2.5, 0]];   // ESTIMATE
wins   = [[12.8, 0, 2.8, 5.5, 3.5], [12.8, 1, 2.8, 5.5, 3.5], [25.6, 0, 2.8, 5.5, 3.5], [12.0, 2, 2.8, 5.5, 3.5], [12.0, 3, 2.4, 3, 4.5]];
doors  = [[2.8, 1, 3.2, 7, 0], [2.8, 0, 3.2, 7, 0], [48.0, 1, 6, 8, 2], [48.0, 0, 6, 8, 2]];
bays   = [[25.6, 1, 8, 3]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[19.2, 12.0, 18.5]],
      plat  = [-6, 76, 10, 0.6],
      main  = 0, rooms = [[0, 18, 0], [18, 12, 1], [30, 14, 6], [44, 20, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
