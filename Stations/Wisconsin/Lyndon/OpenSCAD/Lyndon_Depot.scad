// =====================================================================
//  MILWAUKEE ROAD - LYNDON, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: C.M. and St.P. Depot, Lyndon Station, Wis., postcard
//  The photographs show: long low gable frame depot, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 64 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 64, 0, 24, 12.5, 0.45, 1, 2, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [42, 1, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [8, 0, 2.8, 6, 3.9, 0], [24, 0, 2.8, 6, 3.9, 0], [40, 0, 2.8, 6, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0], [34, 1, 3.2, 7, 0, 0], [54, 1, 7, 8, 2, 0], [12, 3, 7, 8, 2, 0], [54, 0, 7, 8, 2, 0]];
bays   = [[24, 1, 10, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[14, 12, 20.9]],
      plat  = [-8, 80, 12, 0.6],
      main  = 0, rooms = [[0, 18, 0], [18, 10.95, 1], [28.95, 35.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
