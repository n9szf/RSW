// =====================================================================
//  MILWAUKEE ROAD - RENO, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Reno 1954 (three photos)
//  The photographs show: the small late depot: low gable roof, porch-like recess at the door, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 36 x 14 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 36, 0, 14, 10.8, 0.45, 1, 2, 0]];
wins   = [[13.35, 1, 2.6, 4.8, 3.9, 0], [16.65, 1, 2.6, 4.8, 3.9, 0], [6, 1, 2.8, 4.8, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [9, 0, 2.8, 4.8, 3.9, 0], [27, 0, 2.8, 4.8, 3.9, 0]];
doors  = [[28, 1, 3.2, 6.2, 0, 0], [23, 1, 3.2, 6.2, 0, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[22, 7, 16.95]],
      plat  = [-8, 52, 12, 0.6],
      main  = 0, rooms = [[0, 12, 0], [12, 12, 1], [24, 12, 0]]);

