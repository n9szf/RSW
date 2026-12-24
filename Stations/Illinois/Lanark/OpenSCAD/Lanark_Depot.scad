// =====================================================================
//  MILWAUKEE ROAD - LANARK, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Lanark 1953 and 1960 (three photos)
//  The photographs show: wide gable depot with deep bracketed eaves, freight door under attic windows in one end, doors and windows in the other.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 64 x 32 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 64, 0, 32, 14.5, 0.5, 1, 4, 0]];
wins   = [[41, 1, 2.8, 6, 3.9, 0], [13, 1, 2.8, 6, 3.9, 0], [6, 1, 2.8, 6, 3.9, 0], [13.4, 3, 2.4, 4, 12, 0], [18.6, 3, 2.4, 4, 12, 0], [24, 2, 2.8, 6, 3.9, 0], [8, 2, 2.8, 6, 3.9, 0], [8, 0, 2.8, 6, 3.9, 0], [24, 0, 2.8, 6, 3.9, 0], [40, 0, 2.8, 6, 3.9, 0]];
doors  = [[52, 1, 7, 8, 2, 0], [20, 1, 3.2, 7, 0, 0], [16, 3, 7, 8, 2, 0], [16, 2, 3.2, 7, 0, 0], [52, 0, 7, 8, 2, 0]];
bays   = [[30, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[26, 16, 25.5]],
      plat  = [-8, 80, 12, 0.6],
      main  = 0, rooms = [[0, 24, 0], [24, 12, 1], [36, 28, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
