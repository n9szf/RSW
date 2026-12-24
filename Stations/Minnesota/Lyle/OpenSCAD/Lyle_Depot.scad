// =====================================================================
//  MILWAUKEE ROAD - LYLE, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Lyle 1960
//  The photographs show: wide one-storey gable depot, dark, a door between two windows in the end, one large chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 28 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 28, 13.5, 0.52, 1, 3.5, 0]];
wins   = [[7, 1, 2.8, 6, 3.9, 0], [34, 1, 2.8, 6, 3.9, 0], [22, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [9, 0, 2.8, 6, 3.9, 0], [27, 0, 2.8, 6, 3.9, 0]];
doors  = [[27, 1, 3.2, 7, 0, 0], [44, 1, 7, 8, 2, 0], [15, 2, 3.2, 7, 0, 0], [14, 3, 7, 8, 2, 0], [44, 0, 7, 8, 2, 0]];
bays   = [[17, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[16, 14, 23.78]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 11, 0], [11, 11.95, 1], [22.95, 31.05, 3]]);
x_band(blocks, wins, doors, bays, 3.4);
