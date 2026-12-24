// =====================================================================
//  MILWAUKEE ROAD - POUND, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Pound 1948
//  The photographs show: light-coloured gable depot, blank freight end, small bay, one chimney with a corbelled top.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 52 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 52, 0, 24, 13, 0.5, 1, 2, 0]];
wins   = [[12, 1, 2.8, 6, 3.9, 0], [6, 1, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [8.67, 0, 2.8, 6, 3.9, 0], [26, 0, 2.8, 6, 3.9, 0]];
doors  = [[45, 1, 7, 8, 2, 0], [36, 1, 3.2, 7, 0, 0], [19, 1, 3.2, 7, 0, 0], [45, 0, 7, 8, 2, 0]];
bays   = [[28, 1, 7, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[32, 12, 22]],
      plat  = [-8, 68, 12, 0.6],
      main  = 0, rooms = [[0, 22, 0], [22, 10.95, 1], [32.95, 19.05, 3]]);

