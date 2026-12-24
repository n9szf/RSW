// =====================================================================
//  MILWAUKEE ROAD - FOX LAKE, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Fox Lake Illinois station postcard, about 1910
//  The photographs show: hip roof with very wide eaves; seen over a crowd, so the openings are not visible.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 52 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 52, 0, 24, 13.8, 0.55, 0, 5, 0]];
wins   = [[6, 1, 2.8, 5.95, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [8.67, 0, 2.8, 5.95, 3.9, 0], [26, 0, 2.8, 5.95, 3.9, 0], [43.33, 0, 2.8, 5.95, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [35, 1, 3.2, 7, 0, 0], [44, 1, 5.4, 7, 1, 0], [12, 3, 5.4, 7, 1, 0]];
bays   = [[24, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 12.8, 23.4]],
      plat  = [-8, 68, 12, 0.6],
      main  = 0, rooms = [[0, 18, 0], [18, 10.95, 1], [28.95, 23.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
