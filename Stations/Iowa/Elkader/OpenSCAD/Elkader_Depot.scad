// =====================================================================
//  MILWAUKEE ROAD - ELKADER, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Elkader 1960 (two photos)
//  The photographs show: gable frame depot, two large windows in one end, freight door in the other.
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
blocks = [[0, 58, 0, 24, 13, 0.55, 1, 2.5, 0]];
wins   = [[51, 1, 2.8, 6, 3.9, 0], [24, 1, 2.8, 6, 3.9, 0], [18, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [21.75, 0, 2.8, 6, 3.9, 0], [36.25, 0, 2.8, 6, 3.9, 0], [50.75, 0, 2.8, 6, 3.9, 0]];
doors  = [[31, 1, 3.2, 7, 0, 0], [12, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [12, 0, 7, 8, 2, 0]];
bays   = [[41, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[38, 12, 22.6]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 35.05, 3], [35.05, 11.95, 1], [47, 11, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
