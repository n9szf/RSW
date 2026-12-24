// =====================================================================
//  MILWAUKEE ROAD - SHERBURN, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: west2k.com Martin County stations: three views and a 1928 map
//  The photographs show: hip roof, freight door in the end; side only partly seen.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 60 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 60, 0, 24, 12.5, 0.5, 0, 3, 0]];
wins   = [[18, 1, 2.8, 5.9, 3.9, 0], [45, 1, 2.8, 5.9, 3.9, 0], [53, 1, 2.8, 5.9, 3.9, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [22.5, 0, 2.8, 5.9, 3.9, 0], [37.5, 0, 2.8, 5.9, 3.9, 0], [52.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[9, 1, 7, 8, 2, 0], [38, 1, 3.2, 7, 0, 0], [12, 2, 5.4, 7, 1, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[28, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[30, 12.8, 21.5]],
      plat  = [-8, 76, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 10.95, 1], [34, 26, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
