// =====================================================================
//  MILWAUKEE ROAD - DICKENS, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Dickens Iowa depot, two views
//  The photographs show: two-storey gable block with a one-storey freight wing in front, blank end wall with the name board.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 34 x 24 + 32 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[32, 34, 0, 24, 12.5, 0.5, 5, 2, 0], [0, 32, 0, 24, 20.5, 0.45, 5, 2, 0]];
wins   = [[42, 1, 2.8, 6, 3.9, 0], [27, 1, 2.8, 4.4, 14, 1], [18, 1, 2.8, 4.4, 14, 1], [8, 1, 2.8, 4.4, 14, 1], [17, 2, 2.8, 6, 3.9, 1], [7, 2, 2.8, 6, 3.9, 1], [17, 2, 2.8, 4.6, 14, 1], [7, 2, 2.8, 4.6, 14, 1], [40.5, 0, 2.8, 6, 3.9, 0], [8, 0, 2.8, 6, 3.9, 1], [8, 0, 2.8, 4.4, 14, 1], [24, 0, 2.8, 6, 3.9, 1], [24, 0, 2.8, 4.4, 14, 1]];
doors  = [[56, 1, 7, 8, 2, 0], [28, 1, 3.2, 7, 0, 1], [8, 1, 3.2, 7, 0, 1], [56, 0, 7, 8, 2, 0]];
bays   = [[18, 1, 9, 2.5, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 12, 28.9]],
      plat  = [-8, 82, 12, 0.6],
      main  = 1, rooms = [[0, 12.67, 0], [12.67, 10.67, 1], [23.33, 8.67, 0]]);
x_roof(blocks[0], 1, 0, 2, [blocks[1]], false, true);
x_eave(blocks[0], 34, 65);
x_roof(blocks[1], 1, 2, 0, [blocks[0]], true, true);
x_eave(blocks[1], 2, 31);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
