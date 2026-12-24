// =====================================================================
//  MILWAUKEE ROAD - PALMYRA, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Palmyra 1952
//  The photographs show: frame depot with clipped gables, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 54 x 26 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2.5;   // the roof runs this far past the end walls
blocks = [[0, 54, 0, 26, 12.5, 0.5, 5, 2.5, 0]];
wins   = [[7, 1, 2.8, 6, 3.9, 0], [13, 1, 2.8, 6, 3.9, 0], [11.35, 2, 2.6, 6, 3.9, 0], [14.65, 2, 2.6, 6, 3.9, 0], [9, 0, 2.8, 6, 3.9, 0], [27, 0, 2.8, 6, 3.9, 0]];
doors  = [[20, 1, 3.2, 7, 0, 0], [43, 1, 7, 8, 2, 0], [13, 3, 7, 8, 2, 0], [43, 0, 7, 8, 2, 0]];
bays   = [[30, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[22, 13, 22]],
      plat  = [-8, 70, 12, 0.6],
      main  = 0, rooms = [[0, 24, 0], [24, 10.95, 1], [34.95, 19.05, 3]]);
x_jroof(blocks[0]);
x_eave(blocks[0], 2, 53);
x_band(blocks, wins, doors, bays, 3.4);
