// =====================================================================
//  MILWAUKEE ROAD - KIMBALL, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Kimball South Dakota depot, about 1960
//  The photographs show: frame depot with a slightly clipped gable, one window in the end, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 26, 12, 0.5, 5, 2, 0]];
wins   = [[42, 1, 2.8, 5.9, 3.9, 0], [13, 3, 2.8, 6, 3.9, 0], [25, 0, 2.8, 5.9, 3.9, 0], [41.67, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[33, 1, 3.2, 7, 0, 0], [9, 1, 7, 8, 2, 0], [13, 2, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[23, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[32, 13, 21.5]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 9.95, 1], [29, 21, 0]]);
x_jroof(blocks[0]);
x_eave(blocks[0], 2, 49);
x_band(blocks, wins, doors, bays, 3.4);
