// =====================================================================
//  MILWAUKEE ROAD - BIRD ISLAND, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Bird Island Minnesota station postcard
//  The photographs show: long two-storey board-and-batten depot with arched windows, lower freight wing beyond.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 64 x 24 + 34 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 64, 0, 24, 21, 0.45, 5, 2, 0], [64, 34, 0, 24, 12.5, 0.45, 5, 2, 0]];
wins   = [[8, 1, 2.8, 6, 3.9, 0], [46, 1, 2.8, 6, 3.9, 0], [8, 1, 2.8, 4.6, 14, 0], [17, 1, 2.8, 4.6, 14, 0], [27, 1, 2.8, 4.6, 14, 0], [38, 1, 2.8, 4.6, 14, 0], [47, 1, 2.8, 4.6, 14, 0], [57, 1, 2.8, 4.6, 14, 0], [18, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [18, 2, 2.8, 4.6, 14, 0], [6, 2, 2.8, 4.6, 14, 0], [8, 0, 2.8, 6, 3.9, 0], [8, 0, 2.8, 4.6, 14, 0], [24, 0, 2.8, 6, 3.9, 0], [24, 0, 2.8, 4.6, 14, 0], [40, 0, 2.8, 6, 3.9, 0], [40, 0, 2.8, 4.6, 14, 0], [72.5, 0, 2.8, 6, 3.9, 1], [89.5, 0, 2.8, 6, 3.9, 1]];
doors  = [[16, 1, 3.2, 7, 0, 0], [38, 1, 3.2, 7, 0, 0], [58, 1, 7, 8, 2, 0], [82, 1, 7, 8, 2, 1], [12, 3, 7, 8, 2, 1], [58, 0, 7, 8, 2, 0], [82, 0, 7, 8, 2, 1]];
bays   = [[27, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 12, 29.4], [46, 12, 29.4]],
      plat  = [-8, 114, 12, 0.6],
      main  = 0, rooms = [[0, 21, 0], [21, 11.95, 1], [32.95, 31.05, 3]]);
x_roof(blocks[0], 1, 2, 3, [blocks[1]], true, true);
x_eave(blocks[0], 2, 63);
x_roof(blocks[1], 1, 0, 2, [blocks[0]], false, true);
x_eave(blocks[1], 66, 97);
x_arch(blocks[0], 18, 2, 2.8, 9.9);
x_arch(blocks[0], 6, 2, 2.8, 9.9);
x_batten(blocks, wins, doors, bays, 3.9, [0, 1]);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
