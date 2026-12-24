// =====================================================================
//  MILWAUKEE ROAD - HOUSTON, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Houston 1954; also west2k.com Houston County stations
//  The photographs show: gable frame depot, big door between two windows in the end, two chimneys, dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 58 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 58, 0, 24, 13, 0.5, 1, 3, 0]];
wins   = [[39, 1, 2.8, 6, 3.9, 0], [12, 1, 2.8, 6, 3.9, 0], [5, 1, 2.8, 6, 3.9, 0], [19, 3, 2.8, 6, 3.9, 0], [5, 3, 2.8, 6, 3.9, 0], [17, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [7.25, 0, 2.8, 6, 3.9, 0], [21.75, 0, 2.8, 6, 3.9, 0], [36.25, 0, 2.8, 6, 3.9, 0]];
doors  = [[49, 1, 7, 8, 2, 0], [19, 1, 3.2, 7, 0, 0], [12, 3, 7, 8, 2, 0], [49, 0, 7, 8, 2, 0]];
bays   = [[29, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[36, 12, 22], [16, 12, 22]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 23, 0], [23, 11.95, 1], [34.95, 23.05, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
