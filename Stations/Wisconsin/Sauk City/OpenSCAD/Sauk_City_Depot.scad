// =====================================================================
//  MILWAUKEE ROAD - SAUK CITY, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Sauk City 1951 (two photos)
//  The photographs show: long gable depot with a round vent in the gable, door between two windows in the end, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 74 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 74, 0, 26, 13.5, 0.58, 1, 3, 0]];
wins   = [[64.35, 1, 2.6, 6, 3.9, 0], [67.65, 1, 2.6, 6, 3.9, 0], [50, 1, 2.8, 6, 3.9, 0], [21, 3, 2.8, 6, 3.9, 0], [6, 3, 2.8, 6, 3.9, 0], [7.4, 0, 2.8, 6, 3.9, 0], [37, 0, 2.8, 6, 3.9, 0], [51.8, 0, 2.8, 6, 3.9, 0], [66.6, 0, 2.8, 6, 3.9, 0]];
doors  = [[58, 1, 3.2, 7, 0, 0], [31, 1, 3.2, 7, 0, 0], [20, 1, 7, 8, 2, 0], [8, 1, 7, 8, 2, 0], [13, 3, 3.2, 7, 0, 0], [13, 2, 7, 8, 2, 0], [20, 0, 7, 8, 2, 0]];
bays   = [[41, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[50, 13, 24.04]],
      plat  = [-8, 90, 12, 0.6],
      main  = 0, rooms = [[0, 35.05, 3], [35.05, 11.95, 1], [47, 27, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_vent(blocks[0], 3, 15.1, 1.5);
x_band(blocks, wins, doors, bays, 3.4);
