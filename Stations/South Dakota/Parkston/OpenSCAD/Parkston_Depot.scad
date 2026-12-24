// =====================================================================
//  MILWAUKEE ROAD - PARKSTON, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Parkston South Dakota depot, 1960 and 1979 views
//  The photographs show: long frame depot with a low, slightly clipped gable roof, door and window in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 66 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 66, 0, 26, 13, 0.42, 5, 2.5, 0]];
wins   = [[55.35, 1, 2.6, 6, 3.9, 0], [58.65, 1, 2.6, 6, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [24.75, 0, 2.8, 6, 3.9, 0], [41.25, 0, 2.8, 6, 3.9, 0], [57.75, 0, 2.8, 6, 3.9, 0]];
doors  = [[46, 1, 5.4, 7, 1, 0], [22, 1, 3.2, 7, 0, 0], [10, 1, 7, 8, 2, 0], [18, 3, 3.2, 7, 0, 0], [13, 2, 7, 8, 2, 0], [10, 0, 7, 8, 2, 0]];
bays   = [[32, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[48, 13, 21.46]],
      plat  = [-8, 82, 12, 0.6],
      main  = 0, rooms = [[0, 27.05, 3], [27.05, 10.95, 1], [38, 28, 0]]);
x_jroof(blocks[0]);
x_eave(blocks[0], 2, 65);
x_band(blocks, wins, doors, bays, 3.4);
