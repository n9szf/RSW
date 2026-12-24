// =====================================================================
//  MILWAUKEE ROAD - ROTHSCHILD, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Rothschild 1957; also an HO kit of the depot by Engine House Services
//  The photographs show: hip roof with wide bracketed eaves, light walls over a dark band, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 20, 13.2, 0.5, 0, 4.5, 0]];
wins   = [[40, 1, 2.8, 5.85, 3.9, 0], [15, 1, 2.8, 5.85, 3.9, 0], [10, 3, 2.8, 6, 3.9, 0], [23, 0, 2.8, 5.85, 3.9, 0], [38.33, 0, 2.8, 5.85, 3.9, 0]];
doors  = [[33, 1, 5.4, 6.95, 1, 0], [7, 1, 7, 8, 2, 0], [10, 2, 5.4, 7, 1, 0], [7, 0, 7, 8, 2, 0]];
bays   = [[24, 1, 8, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 10.8, 21.2]],
      plat  = [-8, 62, 12, 0.6],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 10.95, 1], [30, 16, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
