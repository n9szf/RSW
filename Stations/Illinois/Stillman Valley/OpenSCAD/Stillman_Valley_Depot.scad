// =====================================================================
//  MILWAUKEE ROAD - STILLMAN VALLEY, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Stillman Valley 1946 and 1960
//  The photographs show: gable frame depot, two tall windows in the end, bracketed eaves, dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 40 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 40, 0, 20, 13, 0.55, 1, 3, 0]];
wins   = [[14, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [30, 0, 2.8, 6, 3.9, 0]];
doors  = [[32, 1, 3.2, 7, 0, 0], [14, 1, 3.2, 7, 0, 0], [6, 1, 7, 8, 2, 0], [10, 2, 5.4, 7, 1, 0], [6, 0, 7, 8, 2, 0]];
bays   = [[23, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 10, 21.5]],
      plat  = [-8, 56, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 9.95, 1], [29, 11, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
