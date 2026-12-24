// =====================================================================
//  MILWAUKEE ROAD - SPAULDING, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Spaulding 1962 (four photos)
//  The photographs show: very small white depot at the EJ&E crossing, gable roof with a cross gable; the tower is not modelled.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 30 x 16 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1.5;   // the roof runs this far past the end walls
blocks = [[0, 30, 0, 16, 11.5, 0.6, 1, 1.5, 0], [8.5, 9, 8, 10, 11.5, 0.94, 2, 1.4, 0]];
wins   = [[5, 1, 2.8, 5.5, 3.9, 0], [11.5, 1, 2.4, 6, 3.9, 1], [14.5, 1, 2.4, 6, 3.9, 1], [23, 1, 2.8, 5.5, 3.9, 0], [8, 2, 2.8, 6, 3.9, 0], [8, 3, 2.8, 6, 3.9, 0], [15, 0, 2.8, 5.5, 3.9, 0]];
doors  = [];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[17, 8, 19.3]],
      plat  = [-8, 46, 12, 0.6],
      main  = 0, rooms = [[0, 8, 0], [8, 10, 1], [18, 12, 0]]);

