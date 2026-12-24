// =====================================================================
//  MILWAUKEE ROAD - HATFIELD, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Depot, Hatfield, Minn., postcard
//  The photographs show: two-storey gable block with a roofed bay and a long one-storey freight wing, two chimneys.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 34 x 26 + 38 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 34, 0, 26, 21, 0.45, 5, 2.5, 0], [34, 38, 2, 24, 12.5, 0.42, 5, 2, 0]];
wins   = [[8, 1, 2.8, 6, 3.9, 0], [10, 1, 2.8, 4.6, 14, 0], [28, 1, 2.8, 4.6, 14, 0], [21, 2, 2.8, 6, 3.9, 0], [5, 2, 2.8, 6, 3.9, 0], [19, 2, 2.8, 4.6, 14, 0], [7, 2, 2.8, 4.6, 14, 0], [8.5, 0, 2.8, 6, 3.9, 0], [8.5, 0, 2.8, 4.6, 14, 0], [25.5, 0, 2.8, 6, 3.9, 0], [25.5, 0, 2.8, 4.6, 14, 0], [62.5, 0, 2.8, 6, 3.9, 1]];
doors  = [[16, 1, 3.2, 7, 0, 0], [48, 1, 7, 8, 2, 1], [62, 1, 7, 8, 2, 1], [15, 2, 3.2, 7, 0, 0], [14, 3, 7, 8, 2, 1], [48, 0, 7, 8, 2, 1]];
bays   = [[26, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[10, 13, 29.85], [28, 13, 29.85]],
      plat  = [-8, 88, 12, 0.6],
      main  = 0, rooms = [[0, 20.33, 0], [20.33, 13.67, 1]]);
x_roof(blocks[0], 1, 2.5, 3, [blocks[1]], true, true);
x_eave(blocks[0], 2, 33);
x_roof(blocks[1], 1, 0, 2.5, [blocks[0]], false, true);
x_eave(blocks[1], 36, 71);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
