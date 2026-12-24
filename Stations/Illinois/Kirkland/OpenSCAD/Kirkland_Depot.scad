// =====================================================================
//  MILWAUKEE ROAD - KIRKLAND, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Kirkland 1946, 1960, 1961 and 1963 (five photos)
//  The photographs show: hip-roofed frame depot with wide bracketed eaves and one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 22, 12.8, 0.45, 0, 4, 0]];
wins   = [[48, 1, 2.8, 5.9, 3.9, 0], [16, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [27, 0, 2.8, 5.9, 3.9, 0], [45, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[41, 1, 3.2, 7, 0, 0], [21, 1, 3.2, 7, 0, 0], [10, 1, 7, 8, 2, 0], [11, 2, 5.4, 7, 1, 0], [10, 0, 7, 8, 2, 0]];
bays   = [[31, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[30, 11.8, 20.75]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 27.05, 3], [27.05, 9.95, 1], [37, 17, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
