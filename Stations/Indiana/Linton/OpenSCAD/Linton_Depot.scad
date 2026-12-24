// =====================================================================
//  MILWAUKEE ROAD - LINTON, IN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Linton 1960
//  The photographs show: long low depot, hip roof with small upright gables at the ends, wide eaves, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 78 x 28 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 78, 0, 28, 13, 0.5, 5, 4, 0]];
wins   = [[7, 1, 2.8, 5.9, 3.9, 0], [31, 1, 2.8, 5.9, 3.9, 0], [37, 1, 2.8, 5.9, 3.9, 0], [66, 1, 2.8, 5.9, 3.9, 0], [21, 2, 2.8, 6, 3.9, 0], [6.35, 2, 2.6, 6, 3.9, 0], [9.65, 2, 2.6, 6, 3.9, 0], [7.8, 0, 2.8, 5.9, 3.9, 0], [39, 0, 2.8, 5.9, 3.9, 0], [54.6, 0, 2.8, 5.9, 3.9, 0], [70.2, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[19, 1, 7, 8, 2, 0], [58, 1, 3.2, 7, 0, 0], [14, 3, 5.4, 7, 1, 0], [19, 0, 7, 8, 2, 0]];
bays   = [[47, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[44, 14, 23]],
      plat  = [-8, 94, 12, 0.6],
      main  = 0, rooms = [[0, 41, 0], [41, 9.95, 1], [50.95, 27.05, 3]]);
x_gablet(blocks[0]);
x_eave(blocks[0], 2, 77);
x_band(blocks, wins, doors, bays, 3.4);
