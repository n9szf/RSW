// =====================================================================
//  MILWAUKEE ROAD - IRON RIDGE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Iron Ridge 1948
//  The photographs show: light-coloured gable depot, freight door and high platform at the near end, two chimneys.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 58 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2.5;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 58, 0, 24, 14, 0.5, 1, 3, 0]];
wins   = [[20, 1, 2.8, 6, 4.9, 0], [48, 1, 2.8, 6, 4.9, 0], [17, 3, 2.8, 6, 4.9, 0], [7, 3, 2.8, 6, 4.9, 0], [7.25, 0, 2.8, 6, 4.9, 0], [21.75, 0, 2.8, 6, 4.9, 0], [36.25, 0, 2.8, 6, 4.9, 0], [50.75, 0, 2.8, 6, 4.9, 0]];
doors  = [[10, 1, 5.4, 7, 1, 0], [40, 1, 3.2, 7, 0, 0], [12, 2, 7, 8, 2, 0]];
bays   = [[30, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[32, 12, 23], [40, 12, 23]],
      plat  = [-8, 74, 12, 1.6],
      main  = 0, rooms = [[0, 24, 3], [24, 12, 1], [36, 22, 0]]);
x_rake(blocks[0], 2);
x_truss(blocks[0], 2);
x_rake(blocks[0], 3);
x_truss(blocks[0], 3);
x_band(blocks, wins, doors, bays, 4.4);
