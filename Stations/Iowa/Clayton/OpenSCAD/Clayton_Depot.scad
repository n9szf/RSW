// =====================================================================
//  MILWAUKEE ROAD - CLAYTON, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Clayton Iowa station under the bluff
//  The photographs show: long two-storey white frame depot, low gable.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 52 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 52, 0, 24, 20.5, 0.42, 1, 2.5, 0]];
wins   = [[46, 1, 2.8, 6, 3.9, 0], [45, 1, 2.8, 4.25, 14, 0], [36, 1, 2.8, 4.25, 14, 0], [28, 1, 2.8, 4.25, 14, 0], [19, 1, 2.8, 4.25, 14, 0], [9, 1, 2.8, 4.25, 14, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [17, 3, 2.8, 4.6, 14, 0], [7, 3, 2.8, 4.6, 14, 0], [26, 0, 2.8, 6, 3.9, 0], [26, 0, 2.8, 4.25, 14, 0], [43.33, 0, 2.8, 6, 3.9, 0], [43.33, 0, 2.8, 4.25, 14, 0]];
doors  = [[39, 1, 3.2, 7, 0, 0], [19, 1, 3.2, 7, 0, 0], [9, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[29, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 12, 28.54]],
      plat  = [-8, 68, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 11.95, 1], [35, 17, 0]]);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
