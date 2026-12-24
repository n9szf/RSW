// =====================================================================
//  MILWAUKEE ROAD - LE CLAIRE, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: At the Depot, Le Claire, Iowa, postcard
//  The photographs show: hip roof with cross gables and wide eaves, two chimneys; seen at a distance.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 24, 13.4, 0.6, 0, 4, 0], [24, 12, 12, 15.5, 13.4, 0.95, 2, 1.4, 0]];
wins   = [[48, 1, 2.8, 5.9, 3.9, 0], [27, 1, 2.4, 6, 3.9, 1], [30, 1, 2.4, 6, 3.9, 1], [33, 1, 2.4, 6, 3.9, 1], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [9, 0, 2.8, 5.9, 3.9, 0], [27, 0, 2.8, 5.9, 3.9, 0], [45, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[41, 1, 3.2, 7, 0, 0], [18, 1, 3.2, 7, 0, 0], [8, 1, 5.4, 7, 1, 0], [12, 2, 5.4, 7, 1, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[38, 12.8, 23.6], [16, 12.8, 23.6]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 24, 3], [24, 12, 1], [36, 18, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
