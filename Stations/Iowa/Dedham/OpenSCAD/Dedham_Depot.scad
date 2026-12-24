// =====================================================================
//  MILWAUKEE ROAD - DEDHAM, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: three views of the CM&StP depot, Dedham, Iowa, one dated 1908
//  The photographs show: two-storey gable block with stick ornament and a one-storey freight wing with a door in the end.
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
blocks = [[0, 34, 0, 24, 12.5, 0.5, 5, 2, 0], [34, 32, 0, 24, 21, 0.5, 5, 2.5, 0]];
wins   = [[24, 1, 2.8, 6, 3.9, 0], [39, 1, 2.8, 4.55, 14, 1], [48, 1, 2.8, 4.55, 14, 1], [58, 1, 2.8, 4.55, 14, 1], [17, 3, 2.8, 6, 3.9, 1], [7, 3, 2.8, 6, 3.9, 1], [17, 3, 2.8, 4.6, 14, 1], [7, 3, 2.8, 4.6, 14, 1], [25.5, 0, 2.8, 6, 3.9, 0], [42, 0, 2.8, 6, 3.9, 1], [42, 0, 2.8, 4.55, 14, 1], [58, 0, 2.8, 6, 3.9, 1], [58, 0, 2.8, 4.55, 14, 1]];
doors  = [[10, 1, 7, 8, 2, 0], [38, 1, 3.2, 7, 0, 1], [58, 1, 3.2, 7, 0, 1], [12, 2, 7, 8, 2, 0], [10, 0, 7, 8, 2, 0]];
bays   = [[48, 1, 9, 2.5, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[46, 12, 30]],
      plat  = [-8, 82, 12, 0.6],
      main  = 1, rooms = [[0, 8.67, 6], [8.67, 10.67, 1], [19.33, 12.67, 0]]);
x_roof(blocks[0], 1, 2, 0, [blocks[1]], true, false);
x_eave(blocks[0], 2, 33);
x_truss(blocks[0], 2);
x_roof(blocks[1], 1, 0, 2, [blocks[0]], true, true);
x_eave(blocks[1], 36, 65);
x_truss(blocks[1], 3);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
