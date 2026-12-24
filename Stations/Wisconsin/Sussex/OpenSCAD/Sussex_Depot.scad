// =====================================================================
//  MILWAUKEE ROAD - SUSSEX, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Sussex 1941 and 1952 (three photos)
//  The photographs show: very small depot with a steep bracketed roof, double door on the track side.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 24 x 18 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 24, 0, 18, 13.2, 0.75, 1, 3, 0]];
wins   = [[6, 1, 2.8, 5.85, 3.9, 0], [13, 2, 2.8, 6, 3.9, 0], [12, 0, 2.8, 5.85, 3.9, 0]];
doors  = [[16, 1, 5.4, 6.95, 1, 0], [5, 2, 3.2, 7, 0, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[14, 9, 22.95]],
      plat  = [-8, 40, 12, 0.6],
      main  = 0, rooms = [[0, 8, 0], [8, 8, 1], [16, 8, 6]]);
x_rake(blocks[0], 2);
x_truss(blocks[0], 2);
x_rake(blocks[0], 3);
x_truss(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
