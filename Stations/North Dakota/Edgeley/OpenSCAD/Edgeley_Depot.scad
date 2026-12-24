// =====================================================================
//  MILWAUKEE ROAD - EDGELEY, ND DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: milwaukeeroadarchives.com Edgeley photo
//  The photographs show: gable frame depot, blank end wall with the name board, light green-gray over a dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 44 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: from the colour photograph (the building as it was then)
COL_BODY = "#A9BDB6";

WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 44, 0, 24, 12.5, 0.42, 1, 3, 0]];
wins   = [[8, 1, 2.8, 6, 3.9, 0], [11, 0, 2.8, 6, 3.9, 0]];
doors  = [[37, 1, 7, 8, 2, 0], [29, 1, 3.2, 7, 0, 0], [12, 2, 7, 8, 2, 0], [37, 0, 7, 8, 2, 0]];
bays   = [[19, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 12, 20.54]],
      plat  = [-8, 60, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 9.95, 1], [25, 19, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
