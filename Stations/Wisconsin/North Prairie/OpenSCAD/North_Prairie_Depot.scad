// =====================================================================
//  MILWAUKEE ROAD - NORTH PRAIRIE, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: North Prairie 1952 and 1963 (four photos)
//  The photographs show: wide gable depot, freight door in one end, a pair of windows in the other.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 28 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 28, 13, 0.52, 1, 3, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [12.35, 2, 2.6, 6, 3.9, 0], [15.65, 2, 2.6, 6, 3.9, 0], [9, 0, 2.8, 6, 3.9, 0], [27, 0, 2.8, 6, 3.9, 0]];
doors  = [[44, 1, 7, 8, 2, 0], [33, 1, 3.2, 7, 0, 0], [13, 1, 3.2, 7, 0, 0], [15, 3, 7, 8, 2, 0], [44, 0, 7, 8, 2, 0]];
bays   = [[23, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[24, 14, 23.28]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 17, 0], [17, 9.95, 1], [26.95, 27.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
