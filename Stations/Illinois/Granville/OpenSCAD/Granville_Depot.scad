// =====================================================================
//  MILWAUKEE ROAD - GRANVILLE, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Granville 1960 (two photos)
//  The photographs show: dark frame depot, plain gable, shallow bay near the passenger end, large freight door in the other end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 56 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1.8;   // the roof runs this far past the end walls
blocks = [[0, 56, 0, 24, 12.5, 0.5, 1, 1.8, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [31, 1, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [9.33, 0, 2.8, 6, 3.9, 0], [28, 0, 2.8, 6, 3.9, 0]];
doors  = [[23, 1, 3.2, 7, 0, 0], [44, 1, 7, 8, 2, 0], [12, 3, 7, 8, 2, 0], [44, 0, 7, 8, 2, 0]];
bays   = [[14, 1, 8, 1.2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[14, 12, 21.5]],
      plat  = [-8, 72, 12, 0.6],
      main  = 0, rooms = [[0, 8, 0], [8, 12, 1], [20, 36, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
