// =====================================================================
//  MILWAUKEE ROAD - CALEDONIA, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Caledonia 1954 (two photos)
//  The photographs show: long low hip-roofed depot with bracketed eaves, two tall chimneys, freight door in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 68 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 68, 0, 26, 12.6, 0.4, 0, 4, 0]];
wins   = [[62, 1, 2.8, 5.9, 3.9, 0], [48, 1, 2.8, 5.9, 3.9, 0], [22, 1, 2.8, 5.9, 3.9, 0], [19, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [25.5, 0, 2.8, 5.9, 3.9, 0], [42.5, 0, 2.8, 5.9, 3.9, 0], [59.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[55, 1, 3.2, 7, 0, 0], [28, 1, 3.2, 7, 0, 0], [11, 1, 7, 8, 2, 0], [13, 2, 7, 8, 2, 0], [11, 0, 7, 8, 2, 0]];
bays   = [[38, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[44, 13.8, 20.8], [26, 13.8, 20.8]],
      plat  = [-8, 84, 12, 0.6],
      main  = 0, rooms = [[0, 32, 3], [32, 12, 1], [44, 24, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
