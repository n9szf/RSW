// =====================================================================
//  MILWAUKEE ROAD - GRATIOT, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Gratiot 1948 and 1953 (four photos)
//  The photographs show: hip-roofed frame depot with wide eaves, light over a dark band, one chimney, platform at the freight end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 56 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 56, 0, 26, 13, 0.5, 0, 4, 0]];
wins   = [[50, 1, 2.8, 5.9, 3.9, 0], [18, 3, 2.8, 6, 3.9, 0], [28, 0, 2.8, 5.9, 3.9, 0], [46.67, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[43, 1, 3.2, 7, 0, 0], [23, 1, 3.2, 7, 0, 0], [11, 1, 7, 8, 2, 0], [8, 3, 3.2, 7, 0, 0], [13, 2, 7, 8, 2, 0], [11, 0, 7, 8, 2, 0]];
bays   = [[33, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[34, 13.8, 22.5]],
      plat  = [-8, 72, 12, 0.6],
      main  = 0, rooms = [[0, 27.05, 3], [27.05, 11.95, 1], [39, 17, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
