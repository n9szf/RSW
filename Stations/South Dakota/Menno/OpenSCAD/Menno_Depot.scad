// =====================================================================
//  MILWAUKEE ROAD - MENNO, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Menno South Dakota depot, about 1960
//  The photographs show: two-storey hip-roofed centre with a lower gabled wing at each end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 20 x 26 + 22 x 26 + 26 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.2;   // the roof runs this far past the end walls
blocks = [[0, 20, 0, 26, 12.5, 0.5, 5, 2.2, 0], [20, 22, 0, 26, 20, 0.45, 0, 2, 0], [42, 26, 0, 26, 12.5, 0.5, 5, 2.2, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [13, 1, 2.8, 6, 3.9, 0], [25, 1, 2.8, 3.9, 14, 1], [31, 1, 2.8, 3.9, 14, 1], [37, 1, 2.8, 3.9, 14, 1], [20, 2, 2.8, 6, 3.9, 0], [10, 0, 2.8, 6, 3.9, 0], [31, 0, 2.8, 6, 3.9, 1], [31, 0, 2.8, 3.9, 14, 1]];
doors  = [[55, 1, 7, 8, 2, 2], [10, 2, 3.2, 7, 0, 0], [13, 3, 7, 8, 2, 2], [55, 0, 7, 8, 2, 2]];
bays   = [[31, 1, 10, 2.5, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[32, 13.8, 28.85]],
      plat  = [-8, 84, 12, 0.6],
      main  = 1, rooms = [[0, 7.33, 0], [7.33, 7.33, 1], [14.67, 7.33, 0]]);
x_roof(blocks[0], 1, 2.2, 0, [blocks[1]], true, false);
x_eave(blocks[0], 2, 19);
x_roof(blocks[2], 1, 0, 2.2, [blocks[1]], false, true);
x_eave(blocks[2], 44, 67);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
