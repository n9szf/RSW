// =====================================================================
//  MILWAUKEE ROAD - HARTFORD, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Hartford 1953 (three photos)
//  The photographs show: a steep gabled roof rising out of wide low eaves, shingled gable with a pair of windows, two chimneys.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 60 x 30 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
// Chimneys raised 24 Dec 2026 (Tom) to about 3 ft above the nearby roof: ESTIMATE, no drawing. They ended at or below the roof.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 60, 0, 30, 13, 0.4, 0, 5, 0]];
wins   = [[54, 1, 2.8, 5.9, 3.9, 0], [19, 1, 2.8, 5.9, 3.9, 0], [13, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [22.5, 0, 2.8, 5.9, 3.9, 0], [37.5, 0, 2.8, 5.9, 3.9, 0], [52.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[47, 1, 3.2, 7, 0, 0], [27, 1, 3.2, 7, 0, 0], [8, 1, 7, 8, 2, 0], [21, 3, 3.2, 7, 0, 0], [15, 2, 7, 8, 2, 0], [8, 0, 7, 8, 2, 0]];
bays   = [[37, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[40, 15.8, 28.5], [28, 15.8, 28.5]],
      plat  = [-8, 76, 12, 0.6],
      main  = 0, rooms = [[0, 31.05, 3], [31.05, 11.95, 1], [43, 17, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
x_upper(blocks[0], 22);
