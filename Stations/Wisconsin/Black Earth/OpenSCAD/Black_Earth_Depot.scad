// =====================================================================
//  MILWAUKEE ROAD - BLACK EARTH, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Black Earth 1957 and 1963 (three photos)
//  The photographs show: gable frame depot with bracketed eaves, door and window in the passenger end, large freight door in the other.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 52 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 52, 0, 24, 13, 0.52, 1, 3, 0]];
wins   = [[46, 1, 2.8, 6, 3.9, 0], [19, 1, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [26, 0, 2.8, 6, 3.9, 0], [43.33, 0, 2.8, 6, 3.9, 0]];
doors  = [[26, 1, 3.2, 7, 0, 0], [9, 1, 7, 8, 2, 0], [17, 3, 3.2, 7, 0, 0], [12, 2, 7, 8, 2, 0], [9, 0, 7, 8, 2, 0]];
bays   = [[36, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[28, 12, 22.24]],
      plat  = [-8, 68, 12, 0.6],
      main  = 0, rooms = [[0, 31.05, 3], [31.05, 10.95, 1], [42, 10, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
