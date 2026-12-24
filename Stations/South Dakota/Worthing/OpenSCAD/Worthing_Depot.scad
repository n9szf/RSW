// =====================================================================
//  MILWAUKEE ROAD - WORTHING, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Worthing South Dakota depot, colour photo of the disused building
//  The photographs show: plain gable frame depot, blank end wall, one double door, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1.5;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 24, 12, 0.5, 1, 1.5, 0]];
wins   = [[34, 1, 2.8, 6, 3.9, 0], [7.67, 0, 2.8, 6, 3.9, 0], [23, 0, 2.8, 6, 3.9, 0], [38.33, 0, 2.8, 6, 3.9, 0]];
doors  = [[21, 1, 5.4, 7, 1, 0], [41, 1, 3.2, 7, 0, 0], [12, 3, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[28, 12, 21]],
      plat  = [-8, 62, 12, 0.6],
      main  = 0, rooms = [[0, 17, 0], [17, 9.95, 1], [26.95, 19.05, 3]]);

