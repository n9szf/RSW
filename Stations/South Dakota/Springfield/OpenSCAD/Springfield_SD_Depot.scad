// =====================================================================
//  MILWAUKEE ROAD - SPRINGFIELD, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Springfield South Dakota depot, about 1950; also Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Springfield (the freight part)
//  The photographs show: two-storey gable block with stick ornament, lower freight wing behind.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 30 x 24 + 32 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[32, 30, 0, 24, 21, 0.5, 5, 3, 0], [0, 32, 0, 24, 12.5, 0.5, 5, 2, 0]];
wins   = [[56, 1, 2.8, 6, 3.9, 0], [55, 1, 2.8, 4.3, 14, 0], [47, 1, 2.8, 4.3, 14, 0], [39, 1, 2.8, 4.3, 14, 0], [6, 1, 2.8, 6, 3.9, 1], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [17, 3, 2.8, 4.6, 14, 0], [7, 3, 2.8, 4.6, 14, 0], [47, 0, 2.8, 6, 3.9, 0], [47, 0, 2.8, 4.3, 14, 0], [8, 0, 2.8, 6, 3.9, 1]];
doors  = [[38, 1, 3.2, 7, 0, 0], [18, 1, 7, 8, 2, 1], [12, 2, 7, 8, 2, 1], [18, 0, 7, 8, 2, 1]];
bays   = [[47, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[47, 12, 30]],
      plat  = [-8, 78, 12, 0.6],
      main  = 0, rooms = [[0, 10, 6], [10, 10, 1], [20, 10, 0]]);
x_roof(blocks[0], 1, 3, 3, [blocks[1]], true, true);
x_eave(blocks[0], 34, 61);
x_truss(blocks[0], 3);
x_roof(blocks[1], 1, 3, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 31);
x_truss(blocks[1], 2);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
