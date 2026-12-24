// =====================================================================
//  MILWAUKEE ROAD - RANDOLPH, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Randolph 1948 (two photos)
//  The photographs show: hip-roofed frame depot, two chimneys, dark band, high platform at the freight end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 62 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 62, 0, 26, 13.5, 0.48, 0, 3, 0]];
wins   = [[55, 1, 2.8, 6, 4.4, 0], [19, 3, 2.8, 6, 4.4, 0], [7, 3, 2.8, 6, 4.4, 0], [23.25, 0, 2.8, 6, 4.4, 0], [38.75, 0, 2.8, 6, 4.4, 0], [54.25, 0, 2.8, 6, 4.4, 0]];
doors  = [[48, 1, 3.2, 7, 0, 0], [26, 1, 3.2, 7, 0, 0], [12, 1, 7, 8, 2, 0], [18, 2, 7, 8, 2, 0], [8, 2, 3.2, 7, 0, 0], [12, 0, 7, 8, 2, 0]];
bays   = [[37, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[40, 13.8, 22.74], [28, 13.8, 22.74]],
      plat  = [-8, 78, 12, 1.1],
      main  = 0, rooms = [[0, 31.05, 3], [31.05, 11.95, 1], [43, 19, 0]]);
x_band(blocks, wins, doors, bays, 3.9);
