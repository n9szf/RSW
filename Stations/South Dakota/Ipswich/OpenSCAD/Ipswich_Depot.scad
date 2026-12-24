// =====================================================================
//  MILWAUKEE ROAD - IPSWICH, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Ipswich (disused)
//  The photographs show: plain two-storey gable depot, bare wood.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 44, 0, 26, 20.5, 0.45, 1, 2.5, 0]];
wins   = [[37, 1, 2.8, 6, 3.9, 0], [37, 1, 2.8, 4.17, 14, 0], [26, 1, 2.8, 4.17, 14, 0], [14, 1, 2.8, 4.17, 14, 0], [20, 3, 2.8, 4.6, 14, 0], [12, 3, 2.8, 4.6, 14, 0], [18, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [19, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [19, 2, 2.8, 4.6, 14, 0], [7, 2, 2.8, 4.6, 14, 0], [11, 0, 2.8, 6, 3.9, 0], [11, 0, 2.8, 4.17, 14, 0], [33, 0, 2.8, 6, 3.9, 0], [33, 0, 2.8, 4.17, 14, 0]];
doors  = [[29, 1, 3.2, 7, 0, 0], [9, 1, 3.2, 7, 0, 0]];
bays   = [[19, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[24, 13, 29.35]],
      plat  = [-8, 60, 12, 0.6],
      main  = 0, rooms = [[0, 13, 0], [13, 12, 1], [25, 19, 0]]);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
