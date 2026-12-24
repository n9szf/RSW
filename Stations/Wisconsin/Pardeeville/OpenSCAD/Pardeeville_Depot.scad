// =====================================================================
//  MILWAUKEE ROAD - PARDEEVILLE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Pardeeville 1948 (two photos); also an eBay postcard of the freight end
//  The photographs show: long gable frame depot, two chimneys, deep bracketed eaves, dark paint.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 76 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 76, 0, 26, 13.5, 0.55, 1, 3.5, 0]];
wins   = [[70, 1, 2.8, 6, 3.9, 0], [63, 1, 2.8, 6, 3.9, 0], [26, 1, 2.8, 6, 3.9, 0], [18, 3, 2.8, 6, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [22.8, 0, 2.8, 6, 3.9, 0], [38, 0, 2.8, 6, 3.9, 0], [53.2, 0, 2.8, 6, 3.9, 0], [68.4, 0, 2.8, 6, 3.9, 0]];
doors  = [[56, 1, 3.2, 7, 0, 0], [34, 1, 3.2, 7, 0, 0], [17, 1, 5.4, 7, 1, 0], [7, 1, 7, 8, 2, 0], [13, 2, 7, 8, 2, 0], [7, 0, 7, 8, 2, 0]];
bays   = [[45, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[52, 13, 23.65], [30, 13, 23.65]],
      plat  = [-8, 92, 12, 0.6],
      main  = 0, rooms = [[0, 39.05, 3], [39.05, 11.95, 1], [51, 25, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
