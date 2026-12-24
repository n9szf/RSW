// =====================================================================
//  MILWAUKEE ROAD - BYRON, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Byron 1960, 1961 and 1964 (four photos)
//  The photographs show: long gable frame depot with deep bracketed eaves, attic window, one chimney, dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 66 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 66, 0, 26, 14, 0.5, 1, 4.5, 0]];
wins   = [[60, 1, 2.8, 6, 3.9, 0], [54, 1, 2.8, 6, 3.9, 0], [20, 1, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [13, 3, 2.2, 3.25, 14.4, 0], [24.75, 0, 2.8, 6, 3.9, 0], [41.25, 0, 2.8, 6, 3.9, 0], [57.75, 0, 2.8, 6, 3.9, 0]];
doors  = [[47, 1, 3.2, 7, 0, 0], [27, 1, 3.2, 7, 0, 0], [9, 1, 7, 8, 2, 0], [18, 3, 3.2, 7, 0, 0], [13, 3, 3.2, 7, 0, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[37, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[40, 13, 23.5]],
      plat  = [-8, 82, 12, 0.6],
      main  = 0, rooms = [[0, 31.05, 3], [31.05, 11.95, 1], [43, 23, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
