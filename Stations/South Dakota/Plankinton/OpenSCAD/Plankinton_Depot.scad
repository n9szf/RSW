// =====================================================================
//  MILWAUKEE ROAD - PLANKINTON, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Plankinton South Dakota depot, about 1960
//  The photographs show: clipped-gable end in front of a two-storey hip-roofed block.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 24 x 26 + 24 x 26 + 24 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 24, 0, 26, 12.5, 0.5, 5, 2, 0], [24, 24, 0, 26, 20, 0.45, 0, 2, 0], [48, 24, 0, 26, 12.5, 0.45, 5, 2, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [13, 1, 2.8, 6, 3.9, 0], [28, 1, 2.8, 3.9, 14, 1], [36, 1, 2.8, 3.9, 14, 1], [44, 1, 2.8, 3.9, 14, 1], [20, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [12, 0, 2.8, 6, 3.9, 0], [36, 0, 2.8, 6, 3.9, 1], [36, 0, 2.8, 3.9, 14, 1]];
doors  = [[58, 1, 7, 8, 2, 2], [13, 2, 3.2, 7, 0, 0], [13, 3, 7, 8, 2, 2], [58, 0, 7, 8, 2, 2]];
bays   = [[34, 1, 9, 2.5, 1]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[34, 13.8, 28.85]],
      plat  = [-8, 88, 12, 0.6],
      main  = 1, rooms = [[0, 14, 1], [14, 10, 0]]);
difference() { x_jroof(blocks[0]); fbox(blocks[1][0] + 0.02, -9, 0, blocks[1][1] - 0.04, 99, 99); }
x_eave(blocks[0], 2, 23);
x_roof(blocks[2], 1, 0, 2, [blocks[1]], false, true);
x_eave(blocks[2], 50, 71);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
