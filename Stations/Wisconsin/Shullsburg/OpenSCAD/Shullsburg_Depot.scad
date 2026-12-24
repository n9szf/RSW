// =====================================================================
//  MILWAUKEE ROAD - SHULLSBURG, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Shullsburg 1942 and 1956 (three photos)
//  The photographs show: wide frame depot, steep gable with three small arched windows, deep bracketed eaves, one tall chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 32 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 32, 14, 0.65, 1, 4.5, 0]];
wins   = [[44, 1, 2.8, 5.97, 3.9, 0], [36, 1, 2.8, 5.97, 3.9, 0], [27, 3, 2.8, 6, 3.9, 0], [5, 3, 2.8, 6, 3.9, 0], [13.6, 3, 1.5, 3, 14.8, 0], [16, 3, 1.5, 3, 14.8, 0], [18.4, 3, 1.5, 3, 14.8, 0], [25, 0, 2.8, 5.97, 3.9, 0], [41.67, 0, 2.8, 5.97, 3.9, 0]];
doors  = [[15, 1, 3.2, 7, 0, 0], [6, 1, 7, 8, 2, 0], [19, 3, 3.2, 7, 0, 0], [13, 3, 3.2, 7, 0, 0], [16, 2, 7, 8, 2, 0], [6, 0, 7, 8, 2, 0]];
bays   = [[25, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[30, 16, 27.4]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 11.95, 1], [31, 19, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_arch(blocks[0], 13.6, 3, 1.5, 17.8);
x_arch(blocks[0], 16, 3, 1.5, 17.8);
x_arch(blocks[0], 18.4, 3, 1.5, 17.8);
x_band(blocks, wins, doors, bays, 3.4);
