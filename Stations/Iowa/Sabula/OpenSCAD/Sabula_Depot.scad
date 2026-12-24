// =====================================================================
//  MILWAUKEE ROAD - SABULA, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Sabula 1947 (three photos)
//  The photographs show: gable depot with a cross gable over the office, seen as one storey from the track; it stands on a bank and has a lower storey on the town side, which is not modelled.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 60 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 60, 0, 24, 13, 0.5, 1, 2.5, 0], [20, 12, 12, 14, 13, 0.88, 2, 1.4, 0]];
wins   = [[5, 1, 2.8, 6, 3.9, 0], [17, 1, 2.8, 6, 3.9, 0], [23, 1, 2.4, 6, 3.9, 1], [26, 1, 2.4, 6, 3.9, 1], [29, 1, 2.4, 6, 3.9, 1], [38, 1, 2.8, 6, 3.9, 0], [10.35, 2, 2.6, 6, 3.9, 0], [13.65, 2, 2.6, 6, 3.9, 0], [7.5, 0, 2.8, 6, 3.9, 0], [22.5, 0, 2.8, 6, 3.9, 0], [37.5, 0, 2.8, 6, 3.9, 0]];
doors  = [[11, 1, 3.2, 7, 0, 0], [48, 1, 7, 8, 2, 0], [48, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[18, 12, 22]],
      plat  = [-8, 76, 12, 0.6],
      main  = 0, rooms = [[0, 20, 0], [20, 12, 1], [32, 28, 3]]);

