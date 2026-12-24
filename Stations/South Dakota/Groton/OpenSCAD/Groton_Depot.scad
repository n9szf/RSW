// =====================================================================
//  MILWAUKEE ROAD - GROTON, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Groton South Dakota depot postcard
//  The photographs show: long gable frame depot with a cross gable over the office.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 76 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 76, 0, 24, 13, 0.5, 1, 3, 0], [26, 14, 12, 14.5, 13, 0.75, 2, 1.4, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [20, 1, 2.8, 6, 3.9, 0], [30, 1, 2.4, 6, 3.9, 1], [33, 1, 2.4, 6, 3.9, 1], [36, 1, 2.4, 6, 3.9, 1], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [7.6, 0, 2.8, 6, 3.9, 0], [22.8, 0, 2.8, 6, 3.9, 0], [38, 0, 2.8, 6, 3.9, 0], [53.2, 0, 2.8, 6, 3.9, 0]];
doors  = [[14, 1, 3.2, 7, 0, 0], [46, 1, 3.2, 7, 0, 0], [56, 1, 5.4, 7, 1, 0], [68, 1, 7, 8, 2, 0], [12, 3, 7, 8, 2, 0], [68, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[28, 12, 22], [46, 12, 22]],
      plat  = [-8, 92, 12, 0.6],
      main  = 0, rooms = [[0, 27, 0], [27, 9.95, 1], [36.95, 39.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
