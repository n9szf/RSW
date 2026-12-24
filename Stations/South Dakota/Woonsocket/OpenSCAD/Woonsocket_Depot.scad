// =====================================================================
//  MILWAUKEE ROAD - WOONSOCKET, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Woonsocket
//  The photographs show: one-storey depot with clipped gables, door and window in the end; white today.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 58 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 58, 0, 24, 12.5, 0.45, 5, 2.5, 0]];
wins   = [[46.35, 1, 2.6, 6, 3.9, 0], [49.65, 1, 2.6, 6, 3.9, 0], [17, 3, 2.8, 6, 3.9, 0], [21.75, 0, 2.8, 6, 3.9, 0], [36.25, 0, 2.8, 6, 3.9, 0], [50.75, 0, 2.8, 6, 3.9, 0]];
doors  = [[36, 1, 3.2, 7, 0, 0], [16, 1, 3.2, 7, 0, 0], [7, 1, 7, 8, 2, 0], [7, 3, 3.2, 7, 0, 0], [12, 2, 7, 8, 2, 0], [7, 0, 7, 8, 2, 0]];
bays   = [[26, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[40, 12, 20.9]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 20, 3], [20, 12, 1], [32, 26, 0]]);
x_jroof(blocks[0]);
x_eave(blocks[0], 2, 57);
