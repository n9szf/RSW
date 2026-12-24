// =====================================================================
//  MILWAUKEE ROAD - PRESTON, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Preston 1947 and 1954 (six photos)
//  The photographs show: low hip roof at one end, a plain gable with two windows at the other, two chimneys, dark lower walls.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 40 x 26 + 30 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 40, 0, 26, 12.5, 0.42, 5, 2.5, 0], [40, 30, 2, 24, 12.5, 0.42, 5, 2.5, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [13, 1, 2.8, 6, 3.9, 0], [18, 2, 2.8, 6, 3.9, 0], [8, 2, 2.8, 6, 3.9, 0], [19, 3, 2.8, 6, 3.9, 1], [9, 3, 2.8, 6, 3.9, 1], [10, 0, 2.8, 6, 3.9, 0], [30, 0, 2.8, 6, 3.9, 0], [55, 0, 2.8, 6, 3.9, 1]];
doors  = [[33, 1, 3.2, 7, 0, 0], [48, 1, 7, 8, 2, 1], [62, 1, 7, 8, 2, 1], [48, 0, 7, 8, 2, 1]];
bays   = [[23, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[14, 13.8, 20.96], [34, 13.8, 20.96]],
      plat  = [-8, 86, 12, 0.6],
      main  = 0, rooms = [[0, 17, 0], [17, 12, 1], [29, 11, 0]]);
x_roof(blocks[0], 0, 2.5, 15.5, [blocks[1]], true, true);
x_eave(blocks[0], 2, 39);
x_roof(blocks[1], 1, 14.5, 2.5, [blocks[0]], true, true);
x_eave(blocks[1], 42, 69);
x_band(blocks, wins, doors, bays, 3.4);
