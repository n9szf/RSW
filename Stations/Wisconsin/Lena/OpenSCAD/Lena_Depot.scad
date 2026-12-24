// =====================================================================
//  MILWAUKEE ROAD - LENA, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Lena 1948
//  The photographs show: light-coloured gable depot, two windows in the end, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 58 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 58, 0, 26, 13, 0.52, 1, 2, 0]];
wins   = [[40, 1, 2.8, 6, 3.9, 0], [20, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [21.75, 0, 2.8, 6, 3.9, 0], [36.25, 0, 2.8, 6, 3.9, 0], [50.75, 0, 2.8, 6, 3.9, 0]];
doors  = [[48, 1, 3.2, 7, 0, 0], [20, 1, 3.2, 7, 0, 0], [9, 1, 7, 8, 2, 0], [13, 2, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[30, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[36, 13, 22.76]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 24, 3], [24, 12, 1], [36, 22, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
