// =====================================================================
//  MILWAUKEE ROAD - HUDSON, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Hudson; also a 1960 view and a colour photo of the building at its new site
//  The photographs show: long low hip-roofed depot with bracketed eaves.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 74 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 74, 0, 24, 12.6, 0.45, 0, 3.5, 0]];
wins   = [[13, 1, 2.8, 5.93, 3.9, 0], [6, 1, 2.8, 5.93, 3.9, 0], [12, 3, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [7.4, 0, 2.8, 5.93, 3.9, 0], [22.2, 0, 2.8, 5.93, 3.9, 0], [37, 0, 2.8, 5.93, 3.9, 0], [51.8, 0, 2.8, 5.93, 3.9, 0]];
doors  = [[65, 1, 7, 8, 2, 0], [52, 1, 5.4, 7, 1, 0], [42, 1, 3.2, 7, 0, 0], [20, 1, 3.2, 7, 0, 0], [65, 0, 7, 8, 2, 0]];
bays   = [[31, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[28, 12.8, 21]],
      plat  = [-8, 90, 12, 0.6],
      main  = 0, rooms = [[0, 25, 0], [25, 9.95, 1], [34.95, 39.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
