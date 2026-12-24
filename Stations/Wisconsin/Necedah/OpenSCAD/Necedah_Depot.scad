// =====================================================================
//  MILWAUKEE ROAD - NECEDAH, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Necedah 1952
//  The photographs show: plain light-coloured frame depot, low gable, one window in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 42 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 42, 0, 20, 12, 0.42, 1, 2, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [20, 1, 2.8, 6, 3.9, 0], [10, 2, 2.8, 6, 3.9, 0], [10.5, 0, 2.8, 6, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [32, 1, 7, 8, 2, 0], [10, 3, 5.4, 7, 1, 0], [32, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[20, 10, 19.2]],
      plat  = [-8, 58, 12, 0.6],
      main  = 0, rooms = [[0, 15, 0], [15, 11.95, 1], [26.95, 15.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
