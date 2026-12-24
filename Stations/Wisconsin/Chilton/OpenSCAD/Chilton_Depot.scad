// =====================================================================
//  MILWAUKEE ROAD - CHILTON, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Chilton 1948
//  The photographs show: hip-roofed depot with an open porch on columns at one end, three chimneys and roof ventilators.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 70 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 70, 0, 26, 13, 0.45, 0, 3.5, 0]];
wins   = [[57, 1, 2.8, 6, 3.9, 0], [51, 1, 2.8, 6, 3.9, 0], [22, 1, 2.8, 6, 3.9, 0], [19, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [8.75, 0, 2.8, 6, 3.9, 0], [26.25, 0, 2.8, 6, 3.9, 0], [43.75, 0, 2.8, 6, 3.9, 0], [61.25, 0, 2.8, 6, 3.9, 0]];
doors  = [[64, 1, 3.2, 7, 0, 0], [30, 1, 3.2, 7, 0, 0], [11, 1, 5.4, 7, 1, 0], [13, 3, 3.2, 7, 0, 0], [13, 2, 5.4, 7, 1, 0]];
bays   = [[40, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [[70, 18, 2, 22, 11, 0.3, 0, 3, 3, 2]], wins = wins, doors = doors, bays = bays,
      chims = [[42, 13.8, 21.85], [30, 13.8, 21.85], [10, 13.8, 21.85]],
      plat  = [-8, 86, 12, 0.6],
      main  = 0, rooms = [[0, 35.05, 3], [35.05, 10.95, 1], [46, 24, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
