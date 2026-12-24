// =====================================================================
//  MILWAUKEE ROAD - ORIENT, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Orient (disused)
//  The photographs show: gable frame depot, door and freight door side by side in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 48 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1.5;   // the roof runs this far past the end walls
blocks = [[0, 48, 0, 24, 13, 0.58, 1, 1.5, 0]];
wins   = [[8, 1, 2.8, 6, 3.9, 0], [8, 0, 2.8, 6, 3.9, 0], [24, 0, 2.8, 6, 3.9, 0]];
doors  = [[16, 1, 3.2, 7, 0, 0], [39, 1, 7, 8, 2, 0], [19, 2, 3.2, 7, 0, 0], [10, 2, 7, 8, 2, 0], [12, 3, 7, 8, 2, 0], [39, 0, 7, 8, 2, 0]];
bays   = [[25, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 12, 22.96]],
      plat  = [-8, 64, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 11.95, 1], [31, 17, 0]]);

