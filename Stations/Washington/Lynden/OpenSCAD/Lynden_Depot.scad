// =====================================================================
//  MILWAUKEE ROAD - LYNDEN, WA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Lynden Washington depot, two rrpicturearchives photos
//  The photographs show: two-part gable depot on a high base, the freight half lower, small attic window, porch over the end door.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 38 x 28 + 32 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 3;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[32, 38, 0, 28, 16, 0.62, 5, 2, 0], [0, 32, 2, 26, 14.5, 0.55, 5, 2, 0]];
wins   = [[63, 1, 2.8, 6, 5.4, 0], [55, 1, 2.8, 6, 5.4, 0], [21, 3, 2.8, 6, 5.4, 0], [14, 3, 2.2, 3.6, 16.4, 0], [41.5, 0, 2.8, 6, 5.4, 0], [60.5, 0, 2.8, 6, 5.4, 0], [8, 0, 2.8, 6, 5.4, 1]];
doors  = [[36, 1, 3.2, 7, 0, 0], [24, 1, 7, 8, 2, 1], [10, 1, 7, 8, 2, 1], [10, 3, 3.2, 7, 0, 0], [15, 2, 7, 8, 2, 1], [24, 0, 7, 8, 2, 1]];
bays   = [[44, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[58, 14, 27.68], [36, 14, 27.68]],
      plat  = [-8, 86, 12, 2.1],
      main  = 0, rooms = [[0, 18, 1], [18, 20, 0]]);
x_roof(blocks[0], 1, 3, 2, [blocks[1]], true, true);
x_eave(blocks[0], 34, 69);
x_roof(blocks[1], 1, 2, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 31);
x_band(blocks, wins, doors, bays, 4.9);
