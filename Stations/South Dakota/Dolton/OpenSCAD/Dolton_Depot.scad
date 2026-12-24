// =====================================================================
//  MILWAUKEE ROAD - DOLTON, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): Dolton; also MILW Depot Dolton, S.D., 1980
//  The photographs show: gable frame depot with big brackets, bay with tall windows, boarded opening in the end; red with white trim today.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 22, 12.7, 0.55, 1, 3, 0]];
wins   = [[6, 1, 2.8, 5.95, 3.9, 0], [29, 1, 2.8, 5.95, 3.9, 0], [7.67, 0, 2.8, 5.95, 3.9, 0], [23, 0, 2.8, 5.95, 3.9, 0]];
doors  = [[11, 1, 3.2, 7, 0, 0], [38, 1, 7, 8, 2, 0], [12, 2, 3.2, 7, 0, 0], [11, 3, 7, 8, 2, 0], [38, 0, 7, 8, 2, 0]];
bays   = [[20, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[18, 11, 21.75]],
      plat  = [-8, 62, 12, 0.6],
      main  = 0, rooms = [[0, 14, 0], [14, 12, 1], [26, 20, 3]]);
x_rake(blocks[0], 2);
x_rake(blocks[0], 3);
x_band(blocks, wins, doors, bays, 3.4);
