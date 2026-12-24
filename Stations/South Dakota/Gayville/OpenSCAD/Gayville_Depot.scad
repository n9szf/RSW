// =====================================================================
//  MILWAUKEE ROAD - GAYVILLE, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Gayville South Dakota depot, about 1950
//  The photographs show: gable frame depot in snow, one window in the end, dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 42 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 42, 0, 24, 12.5, 0.5, 1, 3, 0]];
wins   = [[12, 3, 2.8, 6, 3.9, 0], [31.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[34, 1, 3.2, 7, 0, 0], [16, 1, 3.2, 7, 0, 0], [7, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [7, 0, 7, 8, 2, 0]];
bays   = [[25, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 12, 21.5]],
      plat  = [-8, 58, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 11.95, 1], [31, 11, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
