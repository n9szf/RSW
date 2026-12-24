// =====================================================================
//  MILWAUKEE ROAD - MABEL, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Mabel 1954
//  The photographs show: long hip-roofed depot with wide eaves, two chimneys, dark lower walls.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 62 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 62, 0, 26, 12.7, 0.42, 0, 4, 0]];
wins   = [[6, 1, 2.8, 5.92, 3.9, 0], [20, 1, 2.8, 5.92, 3.9, 0], [18, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [7.75, 0, 2.8, 5.92, 3.9, 0], [23.25, 0, 2.8, 5.92, 3.9, 0], [38.75, 0, 2.8, 5.92, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [40, 1, 3.2, 7, 0, 0], [51, 1, 7, 8, 2, 0], [13, 3, 7, 8, 2, 0], [51, 0, 7, 8, 2, 0]];
bays   = [[30, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[16, 13.8, 21.16], [34, 13.8, 21.16]],
      plat  = [-8, 78, 12, 0.6],
      main  = 0, rooms = [[0, 24, 0], [24, 10.95, 1], [34.95, 27.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
