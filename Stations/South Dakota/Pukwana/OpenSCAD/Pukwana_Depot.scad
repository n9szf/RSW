// =====================================================================
//  MILWAUKEE ROAD - PUKWANA, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Pukwana South Dakota depot, about 1920
//  The photographs show: two-storey gable block with stick ornament, bay on the track side, two chimneys, one-storey wing.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 38 x 24 + 30 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 38, 0, 24, 21, 0.5, 5, 2.5, 0], [38, 30, 0, 24, 12.5, 0.45, 5, 2, 0]];
wins   = [[14, 1, 2.8, 6, 3.9, 0], [7, 1, 2.8, 4.55, 14, 0], [15, 1, 2.8, 4.55, 14, 0], [24, 1, 2.8, 4.55, 14, 0], [33, 1, 2.8, 4.55, 14, 0], [17, 2, 2.8, 6, 3.9, 0], [17, 2, 2.8, 4.6, 14, 0], [7, 2, 2.8, 4.6, 14, 0], [9.5, 0, 2.8, 6, 3.9, 0], [9.5, 0, 2.8, 4.55, 14, 0], [28.5, 0, 2.8, 6, 3.9, 0], [28.5, 0, 2.8, 4.55, 14, 0]];
doors  = [[7, 1, 3.2, 7, 0, 0], [33, 1, 3.2, 7, 0, 0], [52, 1, 7, 8, 2, 1], [8, 2, 3.2, 7, 0, 0], [12, 3, 7, 8, 2, 1], [52, 0, 7, 8, 2, 1]];
bays   = [[23, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[10, 12, 30], [28, 12, 30]],
      plat  = [-8, 84, 12, 0.6],
      main  = 0, rooms = [[0, 17, 0], [17, 12, 1], [29, 9, 0]]);
x_roof(blocks[0], 1, 2.5, 3, [blocks[1]], true, true);
x_eave(blocks[0], 2, 37);
x_truss(blocks[0], 2);
x_roof(blocks[1], 1, 0, 2.5, [blocks[0]], false, true);
x_eave(blocks[1], 40, 67);
x_truss(blocks[1], 3);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
