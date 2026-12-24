// =====================================================================
//  MILWAUKEE ROAD - BRISTOL, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Bristol (disused)
//  The photographs show: long depot with clipped gables, door and window in the end, bracketed eaves.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 68 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 68, 0, 26, 13, 0.5, 5, 2.5, 0]];
wins   = [[61, 1, 2.8, 6, 3.9, 0], [49.35, 1, 2.6, 6, 3.9, 0], [52.65, 1, 2.6, 6, 3.9, 0], [18, 3, 2.8, 6, 3.9, 0], [8.5, 0, 2.8, 6, 3.9, 0], [25.5, 0, 2.8, 6, 3.9, 0], [42.5, 0, 2.8, 6, 3.9, 0], [59.5, 0, 2.8, 6, 3.9, 0]];
doors  = [[29, 1, 3.2, 7, 0, 0], [18, 1, 7, 8, 2, 0], [7, 1, 7, 8, 2, 0], [7, 3, 3.2, 7, 0, 0], [13, 2, 7, 8, 2, 0], [18, 0, 7, 8, 2, 0]];
bays   = [[39, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[46, 13, 22.5]],
      plat  = [-8, 84, 12, 0.6],
      main  = 0, rooms = [[0, 35.05, 3], [35.05, 9.95, 1], [45, 23, 0]]);
x_jroof(blocks[0]);
x_eave(blocks[0], 2, 67);
x_band(blocks, wins, doors, bays, 3.4);
