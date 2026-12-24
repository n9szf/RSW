// =====================================================================
//  MILWAUKEE ROAD - ALBANY, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Albany 1942
//  The photographs show: plain gable depot with an attic window, weathered lap boards on the end and vertical boards on the side.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 58 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 58, 0, 24, 14.5, 0.6, 1, 2, 0]];
wins   = [[41, 1, 2.8, 6, 3.9, 0], [27, 1, 2.8, 6, 3.9, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [12, 3, 2.2, 3.6, 14.9, 0], [7.25, 0, 2.8, 6, 3.9, 0], [21.75, 0, 2.8, 6, 3.9, 0], [36.25, 0, 2.8, 6, 3.9, 0], [50.75, 0, 2.8, 6, 3.9, 0]];
doors  = [[48, 1, 3.2, 7, 0, 0], [34, 1, 3.2, 7, 0, 0], [15, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [15, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[38, 12, 24.7]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 11.95, 1], [35, 23, 0]]);

