// =====================================================================
//  MILWAUKEE ROAD - WENTWORTH, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Wentworth (moved, museum)
//  The photographs show: hip-roofed depot with a two-storey part at one end; cream with red trim today.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 34 x 26 + 24 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 34, 0, 26, 12.8, 0.45, 5, 4, 0], [34, 24, 0, 26, 20, 0.5, 0, 2.5, 0]];
wins   = [[7, 1, 2.8, 5.9, 3.9, 0], [14, 1, 2.8, 5.9, 3.9, 0], [38, 1, 2.8, 3.55, 14, 1], [46, 1, 2.8, 3.55, 14, 1], [54, 1, 2.8, 3.55, 14, 1], [18, 2, 2.8, 6, 3.9, 0], [8, 2, 2.8, 6, 3.9, 0], [18, 3, 2.8, 6, 3.9, 1], [8, 3, 2.8, 6, 3.9, 1], [18, 3, 2.8, 4.6, 14, 1], [8, 3, 2.8, 4.6, 14, 1], [8.5, 0, 2.8, 5.9, 3.9, 0], [25.5, 0, 2.8, 5.9, 3.9, 0], [46, 0, 2.8, 6, 3.9, 1], [46, 0, 2.8, 3.55, 14, 1]];
doors  = [[23, 1, 3.2, 7, 0, 0], [53, 1, 3.2, 7, 0, 1]];
bays   = [[44, 1, 9, 2.5, 1]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[46, 13.8, 29.5]],
      plat  = [-8, 74, 12, 0.6],
      main  = 1, rooms = [[0, 14, 1], [14, 10, 0]]);
x_roof(blocks[0], 0, 4, 17, [blocks[1]], true, false);
x_eave(blocks[0], 2, 33);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
