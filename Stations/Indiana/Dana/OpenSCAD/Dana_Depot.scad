// =====================================================================
//  MILWAUKEE ROAD - DANA, IN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Bing image search result, viewed 23 Dec 2026: West Dana Indiana depot, two photos
//  The photographs show: small tall hip-roofed office at the crossing west of the town.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 18 x 14 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 18, 0, 14, 13, 0.6, 0, 2, 0]];
wins   = [[6, 1, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [9, 0, 2.8, 6, 3.9, 0]];
doors  = [[13, 1, 3.2, 7, 0, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[9, 7.8, 20.2]],
      plat  = [-8, 34, 12, 0.6],
      main  = 0, rooms = [[0, 18, 0]]);

