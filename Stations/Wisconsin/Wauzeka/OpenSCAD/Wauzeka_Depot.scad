// =====================================================================
//  MILWAUKEE ROAD - WAUZEKA, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Wauzeka 1938
//  The photographs show: gable frame depot, freight door and platform at the near end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 52 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2.2;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 52, 0, 24, 13.2, 0.52, 1, 2.5, 0]];
wins   = [[33, 1, 2.8, 6, 4.6, 0], [6, 1, 2.8, 6, 4.6, 0], [17, 2, 2.8, 6, 4.6, 0], [7, 2, 2.8, 6, 4.6, 0], [8.67, 0, 2.8, 6, 4.6, 0], [26, 0, 2.8, 6, 4.6, 0]];
doors  = [[43, 1, 7, 8, 2, 0], [14, 1, 3.2, 7, 0, 0], [12, 3, 7, 8, 2, 0], [43, 0, 7, 8, 2, 0]];
bays   = [[24, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 12, 22.44]],
      plat  = [-8, 68, 12, 1.3],
      main  = 0, rooms = [[0, 18, 0], [18, 10.95, 1], [28.95, 23.05, 3]]);
x_band(blocks, wins, doors, bays, 4.1);
