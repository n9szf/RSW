// =====================================================================
//  MILWAUKEE ROAD - EMERY, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Emery South Dakota depot, about 1960
//  The photographs show: long low freight end in front of a two-storey part.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 24 + 24 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[24, 44, 0, 24, 12.5, 0.5, 5, 2, 0], [0, 24, 0, 24, 20, 0.45, 5, 2, 0]];
wins   = [[30, 1, 2.8, 6, 3.9, 0], [18, 1, 2.8, 3.9, 14, 1], [10, 1, 2.8, 3.9, 14, 1], [12, 3, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 1], [7, 2, 2.8, 6, 3.9, 1], [17, 2, 2.8, 4.6, 14, 1], [7, 2, 2.8, 4.6, 14, 1], [35, 0, 2.8, 6, 3.9, 0], [12, 0, 2.8, 6, 3.9, 1], [12, 0, 2.8, 3.9, 14, 1]];
doors  = [[58, 1, 7, 8, 2, 0], [40, 1, 7, 8, 2, 0], [5, 1, 3.2, 7, 0, 1], [58, 0, 7, 8, 2, 0]];
bays   = [[14, 1, 9, 2.5, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[20, 12, 28.4]],
      plat  = [-8, 84, 12, 0.6],
      main  = 1, rooms = [[0, 10, 0], [10, 14, 1]]);
x_roof(blocks[0], 1, 0, 2, [blocks[1]], false, true);
x_eave(blocks[0], 26, 67);
x_roof(blocks[1], 1, 2, 0, [blocks[0]], true, true);
x_eave(blocks[1], 2, 23);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
