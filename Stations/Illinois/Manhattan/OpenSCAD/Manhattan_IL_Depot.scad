// =====================================================================
//  MILWAUKEE ROAD - MANHATTAN, IL DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Manhattan 1952 (three photos)
//  The photographs show: gable frame depot, tall windows, freight door with a small platform, a second freight door in the other end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 50 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
FLOOR = 2;   // high floor, level with the platform
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 50, 0, 24, 14, 0.55, 1, 3, 0]];
wins   = [[44, 1, 2.8, 6, 4.4, 0], [28.35, 1, 2.6, 6, 4.4, 0], [31.65, 1, 2.6, 6, 4.4, 0], [22, 1, 2.8, 6, 4.4, 0], [17, 3, 2.8, 6, 4.4, 0], [7, 3, 2.8, 6, 4.4, 0], [25, 0, 2.8, 6, 4.4, 0], [41.67, 0, 2.8, 6, 4.4, 0]];
doors  = [[38, 1, 3.2, 7, 0, 0], [10, 1, 7, 8, 2, 0], [12, 2, 7, 8, 2, 0], [10, 0, 7, 8, 2, 0]];
bays   = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[26, 12, 23.6]],
      plat  = [-8, 66, 12, 1.1],
      main  = 0, rooms = [[0, 19.05, 3], [19.05, 11.95, 1], [31, 19, 0]]);
x_band(blocks, wins, doors, bays, 3.9);
