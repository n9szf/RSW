// =====================================================================
//  MILWAUKEE ROAD - FREDERICK, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Frederick (later a store)
//  The photographs show: two-storey gable depot with stick ornament; the one-storey wing is assumed.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 30 x 24 + 28 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 30, 0, 24, 20.5, 0.5, 5, 2, 0], [30, 28, 0, 24, 12.5, 0.5, 5, 2, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [7, 1, 2.8, 4.3, 14, 0], [15, 1, 2.8, 4.3, 14, 0], [23, 1, 2.8, 4.3, 14, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [15, 0, 2.8, 6, 3.9, 0], [15, 0, 2.8, 4.3, 14, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [44, 1, 7, 8, 2, 1], [12, 3, 7, 8, 2, 1], [44, 0, 7, 8, 2, 1]];
bays   = [[21, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[16, 12, 29.5]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 16, 0], [16, 14, 1]]);
x_roof(blocks[0], 1, 2, 3, [blocks[1]], true, true);
x_eave(blocks[0], 2, 29);
x_truss(blocks[0], 2);
x_roof(blocks[1], 1, 0, 2, [blocks[0]], false, true);
x_eave(blocks[1], 32, 57);
x_truss(blocks[1], 3);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
