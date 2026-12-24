// =====================================================================
//  MILWAUKEE ROAD - MINNESOTA CITY, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Minnesota City 1951
//  The photographs show: dark gable depot with two small windows in the freight end, low concrete platform.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 22, 13.5, 0.58, 1, 2, 0]];
wins   = [[20, 1, 2.8, 6, 4.4, 0], [47, 1, 2.8, 6, 4.4, 0], [16, 2, 2.8, 6, 4.4, 0], [6, 2, 2.8, 6, 4.4, 0], [27, 0, 2.8, 6, 4.4, 0], [45, 0, 2.8, 6, 4.4, 0]];
doors  = [[9, 1, 7, 8, 2, 0], [40, 1, 3.2, 7, 0, 0], [11, 3, 5.4, 7, 1, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[30, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[26, 11, 22.88]],
      plat  = [-8, 70, 12, 1.1],
      main  = 0, rooms = [[0, 24, 0], [24, 10.95, 1], [34.95, 19.05, 3]]);
x_band(blocks, wins, doors, bays, 3.9);
