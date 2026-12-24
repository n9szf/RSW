// =====================================================================
//  MILWAUKEE ROAD - MENASHA, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: Menasha Milwaukee Road depot, 1980s black-and-white photo
//  The photographs show: wide white frame depot, low gable with deep bracketed eaves all round, three chimneys, dark band at the bottom.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 72 x 34 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 72, 0, 34, 14, 0.5, 1, 5, 0]];
wins   = [[66, 1, 2.8, 6, 3.9, 0], [58, 1, 2.8, 6, 3.9, 0], [28, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [7.2, 0, 2.8, 6, 3.9, 0], [21.6, 0, 2.8, 6, 3.9, 0], [36, 0, 2.8, 6, 3.9, 0], [50.4, 0, 2.8, 6, 3.9, 0], [64.8, 0, 2.8, 6, 3.9, 0]];
doors  = [[38, 1, 3.2, 7, 0, 0], [28, 1, 5.4, 7, 1, 0], [14, 1, 7, 8, 2, 0], [17, 2, 7, 8, 2, 0], [14, 0, 7, 8, 2, 0]];
bays   = [[48, 1, 10, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[50, 17, 25.5], [40, 17, 25.5], [28, 17, 25.5]],
      plat  = [-8, 88, 12, 0.6],
      main  = 0, rooms = [[0, 43.05, 3], [43.05, 10.95, 1], [54, 18, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
