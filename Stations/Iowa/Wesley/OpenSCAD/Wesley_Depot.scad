// =====================================================================
//  MILWAUKEE ROAD - WESLEY, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: CM&StP Depot, Wesley, Iowa, postcard
//  The photographs show: gable frame depot, freight door in the end, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 52 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 52, 0, 26, 12.5, 0.52, 1, 2, 0]];
wins   = [[32, 1, 2.8, 6, 3.9, 0], [6, 1, 2.8, 6, 3.9, 0], [19, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [8.67, 0, 2.8, 6, 3.9, 0], [26, 0, 2.8, 6, 3.9, 0]];
doors  = [[43, 1, 7, 8, 2, 0], [13, 1, 3.2, 7, 0, 0], [13, 3, 7, 8, 2, 0], [43, 0, 7, 8, 2, 0]];
bays   = [[23, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[28, 13, 22.26]],
      plat  = [-8, 68, 12, 0.6],
      main  = 0, rooms = [[0, 17, 0], [17, 11.95, 1], [28.95, 23.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
