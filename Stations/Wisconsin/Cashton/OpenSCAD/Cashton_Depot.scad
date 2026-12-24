// =====================================================================
//  MILWAUKEE ROAD - CASHTON, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Cashton 1959; also a 1980s colour photo of the freight end
//  The photographs show: plain white freight-type depot, gable roof, large door in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2.5;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 1.5;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 26, 15, 0.5, 1, 1.5, 0]];
wins   = [[22, 1, 2.8, 6, 4.9, 0], [38, 1, 2.8, 6, 4.9, 0], [19, 2, 2.8, 6, 4.9, 0], [7, 2, 2.8, 6, 4.9, 0], [27, 0, 2.8, 6, 4.9, 0], [45, 0, 2.8, 6, 4.9, 0]];
doors  = [[12, 1, 7, 8, 2, 0], [29, 1, 3.2, 7, 0, 0], [13, 3, 7, 8, 2, 0], [12, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 13, 24.5]],
      plat  = [-8, 70, 12, 1.6],
      main  = 0, rooms = [[0, 21, 0], [21, 9.95, 1], [30.95, 23.05, 3]]);

