// =====================================================================
//  MILWAUKEE ROAD - COEUR D'ALENE, ID FREIGHT DEPOT
//  Rib Side Works.  HAND-BUILT first shape on the shared builder, nightly buildings 2026-12-24.
//  EVIDENCE: Milwaukee Road construction history, Idaho section 4 (company record, milwaukeeroadarchives.com); Milwaukee Road public timetables, station indexes 1940, 1943 (company); Wikipedia - Coeur d'Alene, Idaho (web)
//  ESTIMATE: height, roof pitch, the window and door places, the office length, the platform, the colours (the 32 x 120 ft size is from the company record).
//  Data in feet: x along the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
GABLE_OUT = 2;
blocks = [[0, 120, 0, 32, 14, 0.4, 1, 2, 0]];
wins   = [[5, 0, 2.8, 5, 3.5], [11, 0, 2.8, 5, 3.5], [5, 1, 2.8, 5, 3.5], [11, 1, 2.8, 5, 3.5], [16, 2, 2.8, 5, 3.5]];
doors  = [[8, 0, 3.2, 7, 0], [30, 0, 8, 9, 2], [30, 1, 8, 9, 2], [54, 0, 8, 9, 2], [54, 1, 8, 9, 2], [78, 0, 8, 9, 2], [78, 1, 8, 9, 2], [102, 0, 8, 9, 2], [102, 1, 8, 9, 2], [16, 3, 8, 9, 2]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[14, 16, 22]],
      plat  = [-4, 128, 8, 3.5],
      main  = 0, rooms = [[0, 16, 1], [16, 104, 3]]);   // rooms ESTIMATE
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
