// =====================================================================
//  MILWAUKEE ROAD - KINGSTON, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Kingston 1941 to 1966 (seven photos)
//  The photographs show: gable frame depot with very deep bracketed eaves, freight doors at one end, an attic door, dark band.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 58 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3.2;   // the roof runs this far past the end walls
blocks = [[0, 58, 0, 24, 13.2, 0.55, 1, 4, 0]];
wins   = [[20, 1, 2.8, 5.9, 3.9, 0], [39, 1, 2.8, 5.9, 3.9, 0], [53, 1, 2.8, 5.9, 3.9, 0], [12, 2, 2.2, 3.3, 13.6, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [7.25, 0, 2.8, 5.9, 3.9, 0], [21.75, 0, 2.8, 5.9, 3.9, 0], [36.25, 0, 2.8, 5.9, 3.9, 0], [50.75, 0, 2.8, 5.9, 3.9, 0]];
doors  = [[10, 1, 5.4, 7, 1, 0], [46, 1, 3.2, 7, 0, 0], [14, 2, 7, 8, 2, 0]];
bays   = [[29, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[34, 12, 22.8]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 11.95, 1], [35, 23, 0]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
