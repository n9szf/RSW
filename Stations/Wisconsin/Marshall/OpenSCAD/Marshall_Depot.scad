// =====================================================================
//  MILWAUKEE ROAD - MARSHALL, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Marshall 1969, disused
//  The photographs show: small brick depot, gable roof, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: brick, default colour; dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 24, 13, 0.5, 1, 2.5, 2]];
wins   = [[12, 3, 2.8, 6, 3.9, 0], [23, 0, 2.8, 6, 3.9, 0], [38.33, 0, 2.8, 6, 3.9, 0]];
doors  = [[36, 1, 3.2, 7, 0, 0], [17, 1, 3.2, 7, 0, 0], [8, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [8, 0, 7, 8, 2, 0]];
bays   = [[26, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 12, 22]],
      plat  = [-8, 62, 12, 0.6],
      main  = 0, rooms = [[0, 20, 3], [20, 12, 1], [32, 14, 0]]);

