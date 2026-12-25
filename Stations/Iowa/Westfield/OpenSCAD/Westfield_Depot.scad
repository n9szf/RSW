// =====================================================================
//  MILWAUKEE ROAD - WESTFIELD, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Westfield Iowa depot, about 1950
//  The photographs show: gable frame depot, boards and battens above wide boards, one window in the end, name board on the side as well.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 44, 0, 22, 12.6, 0.52, 1, 3, 0]];
wins   = [[6, 1, 2.8, 5.94, 3.9, 0], [11, 2, 2.8, 6, 3.9, 0], [11, 0, 2.8, 5.94, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [31, 1, 3.2, 7, 0, 0], [39, 1, 7, 8, 2, 0], [11, 3, 7, 8, 2, 0], [39, 0, 7, 8, 2, 0]];
bays   = [[22, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[20, 11, 21.32]],
      plat  = [-8, 60, 12, 0.6],
      main  = 0, rooms = [[0, 16, 0], [16, 12, 1], [28, 16, 3]]);
x_batten(blocks, wins, doors, bays, 3.9, [0]);
x_band(blocks, wins, doors, bays, 3.4);
