// =====================================================================
//  MILWAUKEE ROAD - JAMAICA, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Depot and elevator, Jamaica, Ia., three copies
//  The photographs show: two-storey gable block with stick ornament, triple window on the track side, one-storey wing.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 36 x 24 + 32 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[32, 36, 0, 24, 21, 0.45, 5, 2.5, 0], [0, 32, 0, 24, 12.5, 0.45, 5, 2, 0]];
wins   = [[62, 1, 2.8, 6, 3.9, 0], [42, 1, 2.4, 6, 3.9, 0], [45, 1, 2.4, 6, 3.9, 0], [48, 1, 2.4, 6, 3.9, 0], [37, 1, 2.8, 6, 3.9, 0], [61, 1, 2.8, 4.6, 14, 0], [52, 1, 2.8, 4.6, 14, 0], [44, 1, 2.8, 4.6, 14, 0], [37, 1, 2.8, 4.6, 14, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [17, 3, 2.8, 4.6, 14, 0], [7, 3, 2.8, 4.6, 14, 0], [41, 0, 2.8, 6, 3.9, 0], [41, 0, 2.8, 4.6, 14, 0], [59, 0, 2.8, 6, 3.9, 0], [59, 0, 2.8, 4.6, 14, 0], [8, 0, 2.8, 6, 3.9, 1]];
doors  = [[55, 1, 3.2, 7, 0, 0], [18, 1, 7, 8, 2, 1], [12, 2, 7, 8, 2, 1], [18, 0, 7, 8, 2, 1]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[50, 12, 29.4]],
      plat  = [-8, 84, 12, 0.6],
      main  = 0, rooms = [[0, 8, 1], [8, 28, 0]]);
x_roof(blocks[0], 1, 3, 2.5, [blocks[1]], true, true);
x_eave(blocks[0], 34, 67);
x_truss(blocks[0], 3);
x_roof(blocks[1], 1, 2.5, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 31);
x_truss(blocks[1], 2);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
