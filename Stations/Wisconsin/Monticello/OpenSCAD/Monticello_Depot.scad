// =====================================================================
//  MILWAUKEE ROAD - MONTICELLO, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Monticello 1942
//  The photographs show: dark gable depot with deep bracketed eaves, freight door with a ramp in the end, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 58 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 58, 0, 26, 13.5, 0.55, 1, 4.5, 0]];
wins   = [[23, 1, 2.8, 5.93, 3.9, 0], [50, 1, 2.8, 5.93, 3.9, 0], [20, 2, 2.8, 6, 3.9, 0], [19, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [21.75, 0, 2.8, 5.93, 3.9, 0], [36.25, 0, 2.8, 5.93, 3.9, 0], [50.75, 0, 2.8, 5.93, 3.9, 0]];
doors  = [[12, 1, 7, 8, 2, 0], [42, 1, 3.2, 7, 0, 0], [10, 2, 7, 8, 2, 0], [12, 0, 7, 8, 2, 0]];
bays   = [[32, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[32, 13, 23.65]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 27.05, 3], [27.05, 10.95, 1], [38, 20, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
