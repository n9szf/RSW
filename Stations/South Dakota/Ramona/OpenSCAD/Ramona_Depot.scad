// =====================================================================
//  MILWAUKEE ROAD - RAMONA, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Ramona South Dakota depot, about 1940; also Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Ramona (now a house)
//  The photographs show: two-storey gable depot with a one-storey bay and wing.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 28 x 24 + 30 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[30, 28, 0, 24, 20.5, 0.45, 5, 2, 0], [0, 30, 2, 22, 12.5, 0.45, 5, 2, 0]];
wins   = [[52, 1, 2.8, 6, 3.9, 0], [51, 1, 2.8, 4.4, 14, 0], [43, 1, 2.8, 4.4, 14, 0], [35, 1, 2.8, 4.4, 14, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [17, 3, 2.8, 4.6, 14, 0], [7, 3, 2.8, 4.6, 14, 0], [44, 0, 2.8, 6, 3.9, 0], [44, 0, 2.8, 4.4, 14, 0]];
doors  = [[44, 1, 3.2, 7, 0, 0], [14, 1, 7, 8, 2, 1], [13, 2, 7, 8, 2, 1], [14, 0, 7, 8, 2, 1]];
bays   = [[36, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[44, 12, 28.9]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 10.67, 1], [10.67, 17.33, 0]]);
x_roof(blocks[0], 1, 3, 2, [blocks[1]], true, true);
x_eave(blocks[0], 32, 57);
x_roof(blocks[1], 1, 2, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 29);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
