// =====================================================================
//  MILWAUKEE ROAD - SPRING GROVE, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Spring Grove 1954
//  The photographs show: low hip-roofed depot, dark, two chimneys.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 58 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 58, 0, 24, 12.5, 0.42, 0, 3, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [40, 1, 2.8, 6, 3.9, 0], [18, 2, 2.8, 6, 3.9, 0], [8, 2, 2.8, 6, 3.9, 0], [7.25, 0, 2.8, 6, 3.9, 0], [21.75, 0, 2.8, 6, 3.9, 0], [36.25, 0, 2.8, 6, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [33, 1, 3.2, 7, 0, 0], [50, 1, 7, 8, 2, 0], [12, 3, 5.4, 7, 1, 0], [50, 0, 7, 8, 2, 0]];
bays   = [[23, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[14, 12.8, 20.54], [28, 12.8, 20.54]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 17, 0], [17, 9.95, 1], [26.95, 31.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
