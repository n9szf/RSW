// =====================================================================
//  MILWAUKEE ROAD - CAMBRIA, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Cambria 1948 (two photos); also a colour slide
//  The photographs show: gable frame depot, bracketed eaves, two chimneys close together, high platform at the freight end, blue-gray.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 64 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 64, 0, 24, 13, 0.52, 1, 3, 0]];
wins   = [[58, 1, 2.8, 6, 3.9, 0], [47, 1, 2.4, 6, 3.9, 0], [50, 1, 2.4, 6, 3.9, 0], [53, 1, 2.4, 6, 3.9, 0], [10, 3, 2.8, 6, 3.9, 0], [24, 0, 2.8, 6, 3.9, 0], [40, 0, 2.8, 6, 3.9, 0], [56, 0, 2.8, 6, 3.9, 0]];
doors  = [[41, 1, 3.2, 7, 0, 0], [22, 1, 3.2, 7, 0, 0], [10, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [10, 0, 7, 8, 2, 0]];
bays   = [[32, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[40, 12, 22.24], [34, 12, 22.24]],
      plat  = [-8, 80, 12, 0.6],
      main  = 0, rooms = [[0, 27.05, 3], [27.05, 10.95, 1], [38, 26, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
