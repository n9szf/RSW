// =====================================================================
//  MILWAUKEE ROAD - CHAMBERLAIN, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Chamberlain
//  The photographs show: low brick depot of a late type with a flat roof and wide flat eaves; an older frame depot probably came before it.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 66 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: brick, default colour; dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 66, 0, 26, 12.5, 0.02, 4, 3, 2]];
wins   = [[47.35, 1, 2.6, 6, 3.9, 0], [50.65, 1, 2.6, 6, 3.9, 0], [39, 1, 2.8, 6, 3.9, 0], [33, 1, 2.8, 6, 3.9, 0], [20, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [24.75, 0, 2.8, 6, 3.9, 0], [41.25, 0, 2.8, 6, 3.9, 0], [57.75, 0, 2.8, 6, 3.9, 0]];
doors  = [[58, 1, 3.2, 7, 0, 0], [26, 1, 3.2, 7, 0, 0], [13, 1, 7, 8, 2, 0], [13, 3, 3.2, 7, 0, 0], [13, 2, 7, 8, 2, 0], [13, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [],
      plat  = [-8, 82, 12, 0.6],
      main  = 0, rooms = [[0, 27.05, 3], [27.05, 11.95, 1], [39, 27, 0]]);

