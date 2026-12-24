// =====================================================================
//  MILWAUKEE ROAD - LAREDO, MO DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Laredo Missouri depot, two colour photos of about 1980
//  The photographs show: two-storey gable depot with a bay and a one-storey wing, white.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 42 x 26 + 26 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[26, 42, 0, 26, 21, 0.42, 5, 2.5, 0], [0, 26, 2, 24, 12.5, 0.4, 5, 2, 0]];
wins   = [[62, 1, 2.8, 6, 3.9, 0], [61, 1, 2.8, 4.6, 14, 0], [52, 1, 2.8, 4.6, 14, 0], [42, 1, 2.8, 4.6, 14, 0], [32, 1, 2.8, 4.6, 14, 0], [18, 3, 2.8, 6, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [18, 3, 2.8, 4.6, 14, 0], [8, 3, 2.8, 4.6, 14, 0], [36.5, 0, 2.8, 6, 3.9, 0], [36.5, 0, 2.8, 4.6, 14, 0], [57.5, 0, 2.8, 6, 3.9, 0], [57.5, 0, 2.8, 4.6, 14, 0]];
doors  = [[54, 1, 3.2, 7, 0, 0], [33, 1, 3.2, 7, 0, 0], [12, 1, 7, 8, 2, 1], [14, 2, 7, 8, 2, 1], [12, 0, 7, 8, 2, 1]];
bays   = [[44, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[48, 13, 29.46]],
      plat  = [-8, 84, 12, 0.6],
      main  = 0, rooms = [[0, 12, 3], [12, 12, 1], [24, 18, 0]]);
x_roof(blocks[0], 1, 3, 2.5, [blocks[1]], true, true);
x_eave(blocks[0], 28, 67);
x_roof(blocks[1], 1, 2.5, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 25);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
