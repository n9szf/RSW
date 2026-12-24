// =====================================================================
//  MILWAUKEE ROAD - LENNOX, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Lennox South Dakota depot, about 1960
//  The photographs show: gable-roofed end in front of a two-storey hip-roofed block over the office.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 22 x 26 + 24 x 26 + 26 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[50, 22, 0, 26, 12.5, 0.5, 5, 2, 0], [26, 24, 0, 26, 20, 0.45, 0, 2, 0], [0, 26, 0, 26, 12.5, 0.45, 5, 2, 0]];
wins   = [[66, 1, 2.8, 6, 3.9, 0], [45, 1, 2.8, 3.9, 14, 1], [38, 1, 2.8, 3.9, 14, 1], [31, 1, 2.8, 3.9, 14, 1], [21, 3, 2.8, 6, 3.9, 0], [14, 3, 2.8, 6, 3.9, 0], [61, 0, 2.8, 6, 3.9, 0], [38, 0, 2.8, 6, 3.9, 1], [38, 0, 2.8, 3.9, 14, 1]];
doors  = [[57, 1, 3.2, 7, 0, 0], [14, 1, 7, 8, 2, 2], [6, 3, 3.2, 7, 0, 0], [13, 2, 7, 8, 2, 2], [14, 0, 7, 8, 2, 2]];
bays   = [[38, 1, 9, 2.5, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[40, 13.8, 28.85]],
      plat  = [-8, 88, 12, 0.6],
      main  = 1, rooms = [[0, 8, 0], [8, 8, 1], [16, 8, 0]]);
x_roof(blocks[0], 1, 0, 2, [blocks[1]], false, true);
x_eave(blocks[0], 52, 71);
x_roof(blocks[2], 1, 2, 0, [blocks[1]], true, false);
x_eave(blocks[2], 2, 25);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
