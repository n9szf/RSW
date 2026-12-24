// =====================================================================
//  MILWAUKEE ROAD - FREEPORT, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Freeport 1946, 1956 and 1961 (three photos)
//  The photographs show: brick station with clipped gables, a triple window in the end, one chimney, open shelter at the other end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 64 x 28 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: brick, default colour; dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 64, 0, 28, 13, 0.5, 5, 3, 2]];
wins   = [[57, 1, 2.8, 6, 3.9, 0], [20, 1, 2.8, 6, 3.9, 0], [12, 1, 2.8, 6, 3.9, 0], [18, 3, 2.8, 6, 3.9, 0], [14, 3, 2.8, 6, 3.9, 0], [10, 3, 2.8, 6, 3.9, 0], [8, 0, 2.8, 6, 3.9, 0], [24, 0, 2.8, 6, 3.9, 0], [40, 0, 2.8, 6, 3.9, 0], [56, 0, 2.8, 6, 3.9, 0]];
doors  = [[49, 1, 3.2, 7, 0, 0], [28, 1, 3.2, 7, 0, 0], [14, 2, 5.4, 7, 1, 0]];
bays   = [[38, 1, 9, 2.5, 0]];
depot(blocks = blocks, pavs = [[-16, 16, 2, 24, 11, 0.3, 0, 3, 3, 2]], wins = wins, doors = doors, bays = bays,
      chims = [[30, 14, 23]],
      plat  = [-8, 80, 12, 0.6],
      main  = 0, rooms = [[0, 32, 3], [32, 12, 1], [44, 20, 0]]);
x_jroof(blocks[0]);
