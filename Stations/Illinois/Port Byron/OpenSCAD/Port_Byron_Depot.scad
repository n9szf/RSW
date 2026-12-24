// =====================================================================
//  MILWAUKEE ROAD - PORT BYRON, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Port Byron 1958
//  The photographs show: small white frame depot, two windows in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 38 x 20 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 38, 0, 20, 12, 0.5, 1, 2, 0]];
wins   = [[14.35, 1, 2.6, 5.9, 3.9, 0], [17.65, 1, 2.6, 5.9, 3.9, 0], [25, 1, 2.8, 5.9, 3.9, 0], [14, 2, 2.8, 6, 3.9, 0], [6, 2, 2.8, 6, 3.9, 0], [9.5, 0, 2.8, 5.9, 3.9, 0], [28.5, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[8, 1, 3.2, 7, 0, 0], [32, 1, 3.2, 7, 0, 0], [10, 3, 5.4, 7, 1, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [],
      plat  = [-8, 54, 12, 0.6],
      main  = 0, rooms = [[0, 13, 0], [13, 9.95, 1], [22.95, 15.05, 3]]);

