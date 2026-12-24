// =====================================================================
//  MILWAUKEE ROAD - WAUSAUKEE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Wausaukee 1948
//  The photographs show: long light gable depot with stick ornament in the gable, bracketed eaves, two chimneys, dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 74 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 74, 0, 24, 13, 0.52, 1, 3, 0]];
wins   = [[67, 1, 2.8, 6, 3.9, 0], [30, 1, 2.8, 6, 3.9, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [7.4, 0, 2.8, 6, 3.9, 0], [37, 0, 2.8, 6, 3.9, 0], [51.8, 0, 2.8, 6, 3.9, 0], [66.6, 0, 2.8, 6, 3.9, 0]];
doors  = [[59, 1, 3.2, 7, 0, 0], [38, 1, 3.2, 7, 0, 0], [17, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [17, 0, 7, 8, 2, 0]];
bays   = [[48, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[50, 12, 22.24], [38, 12, 22.24]],
      plat  = [-8, 90, 12, 0.6],
      main  = 0, rooms = [[0, 43.05, 3], [43.05, 10.95, 1], [54, 20, 0]]);
x_rake(blocks[0], 2);
x_truss(blocks[0], 2);
x_rake(blocks[0], 3);
x_truss(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
