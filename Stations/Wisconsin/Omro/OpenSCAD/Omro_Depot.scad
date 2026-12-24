// =====================================================================
//  MILWAUKEE ROAD - OMRO, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Omro 1948 (three photos)
//  The photographs show: gable frame depot, two windows in the end, one big chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 24, 13, 0.5, 1, 2, 0]];
wins   = [[35, 1, 2.8, 6, 3.9, 0], [17, 3, 2.8, 6, 3.9, 0], [7, 3, 2.8, 6, 3.9, 0], [12, 2, 2.8, 6, 3.9, 0], [25, 0, 2.8, 6, 3.9, 0], [41.67, 0, 2.8, 6, 3.9, 0]];
doors  = [[42, 1, 3.2, 7, 0, 0], [17, 1, 3.2, 7, 0, 0], [8, 1, 7, 8, 2, 0], [8, 0, 7, 8, 2, 0]];
bays   = [[26, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[24, 12, 22]],
      plat  = [-8, 66, 12, 0.6],
      main  = 0, rooms = [[0, 20, 3], [20, 12, 1], [32, 18, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
