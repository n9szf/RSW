// =====================================================================
//  MILWAUKEE ROAD - LUDLOW, MO DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Milwaukee station, Ludlow, Mo., postcard
//  The photographs show: two-storey gable depot; the wing behind is not visible.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 32 x 24 + 24 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[24, 32, 0, 24, 20.5, 0.45, 5, 2, 0], [0, 24, 0, 24, 12.5, 0.45, 5, 2, 0]];
wins   = [[50, 1, 2.8, 6, 3.9, 0], [48, 1, 2.8, 4.4, 14, 0], [40, 1, 2.8, 4.4, 14, 0], [31, 1, 2.8, 4.4, 14, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [17, 3, 2.8, 4.6, 14, 0], [7, 3, 2.8, 4.6, 14, 0], [32, 0, 2.8, 6, 3.9, 0], [32, 0, 2.8, 4.4, 14, 0], [48, 0, 2.8, 6, 3.9, 0], [48, 0, 2.8, 4.4, 14, 0]];
doors  = [[43, 1, 3.2, 7, 0, 0], [12, 1, 7, 8, 2, 1], [12, 2, 7, 8, 2, 1], [12, 0, 7, 8, 2, 1]];
bays   = [[34, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[40, 12, 28.9]],
      plat  = [-8, 72, 12, 0.6],
      main  = 0, rooms = [[0, 15.33, 1], [15.33, 16.67, 0]]);
x_roof(blocks[0], 1, 3, 2, [blocks[1]], true, true);
x_eave(blocks[0], 26, 55);
x_roof(blocks[1], 1, 2, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 23);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
