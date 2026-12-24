// =====================================================================
//  MILWAUKEE ROAD - WATERLOO, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Waterloo 1969; also Stuart Kurth photo, 1984
//  The photographs show: brick depot with arched windows, a round window in the gable, two chimneys.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 72 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: brick, default colour; dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 72, 0, 26, 14, 0.55, 1, 3, 2]];
wins   = [[18, 1, 2.8, 6, 3.9, 0], [24, 1, 2.8, 6, 3.9, 0], [58, 1, 2.8, 6, 3.9, 0], [65, 1, 2.8, 6, 3.9, 0], [20, 2, 2.8, 6, 3.9, 0], [13, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [21.6, 0, 2.8, 6, 3.9, 0], [36, 0, 2.8, 6, 3.9, 0], [50.4, 0, 2.8, 6, 3.9, 0], [64.8, 0, 2.8, 6, 3.9, 0]];
doors  = [[9, 1, 7, 8, 2, 0], [31, 1, 3.2, 7, 0, 0], [51, 1, 3.2, 7, 0, 0], [13, 3, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[41, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[20, 13, 24.15], [48, 13, 24.15]],
      plat  = [-8, 88, 12, 0.6],
      main  = 0, rooms = [[0, 35, 0], [35, 9.95, 1], [44.95, 27.05, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_vent(blocks[0], 2, 15.6, 1.5);
x_arch(blocks[0], 20, 2, 2.8, 9.9);
x_arch(blocks[0], 13, 2, 2.8, 9.9);
x_arch(blocks[0], 6, 2, 2.8, 9.9);
