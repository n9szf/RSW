// =====================================================================
//  MILWAUKEE ROAD - POYNETTE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Poynette 1948 (two photos)
//  The photographs show: long gable frame depot, bracketed eaves, one big chimney, one window in the passenger end, freight door in the other.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 74 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 74, 0, 24, 13, 0.5, 1, 3.5, 0]];
wins   = [[59, 1, 2.8, 6, 3.9, 0], [32, 1, 2.8, 6, 3.9, 0], [12, 3, 2.8, 6, 3.9, 0], [22.2, 0, 2.8, 6, 3.9, 0], [37, 0, 2.8, 6, 3.9, 0], [51.8, 0, 2.8, 6, 3.9, 0], [66.6, 0, 2.8, 6, 3.9, 0]];
doors  = [[66, 1, 3.2, 7, 0, 0], [39, 1, 3.2, 7, 0, 0], [22, 1, 5.4, 7, 1, 0], [10, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [10, 0, 7, 8, 2, 0]];
bays   = [[49, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[44, 12, 22]],
      plat  = [-8, 90, 12, 0.6],
      main  = 0, rooms = [[0, 43.05, 3], [43.05, 11.95, 1], [55, 19, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
