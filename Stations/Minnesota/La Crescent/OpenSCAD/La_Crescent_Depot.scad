// =====================================================================
//  MILWAUKEE ROAD - LA CRESCENT, MN DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: La Crescent 1954
//  The photographs show: very small hip-roofed station with windows all round, dark band, one chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 22 x 16 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 1;   // the roof runs this far past the end walls
blocks = [[0, 22, 0, 16, 10.5, 0.45, 0, 2.5, 0]];
wins   = [[17, 1, 2.8, 4.28, 3.9, 0], [4, 1, 2.8, 4.28, 3.9, 0], [12, 3, 2.8, 5.7, 3.9, 0], [4, 3, 2.8, 5.7, 3.9, 0], [8, 2, 2.8, 5.7, 3.9, 0], [11, 0, 2.8, 4.28, 3.9, 0]];
doors  = [[10, 1, 3.2, 6.2, 0, 0]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[10, 8.8, 17.1]],
      plat  = [-8, 38, 12, 0.6],
      main  = 0, rooms = [[0, 7.33, 0], [7.33, 7.33, 1], [14.67, 7.33, 0]]);
x_band(blocks, wins, doors, bays, 3.4);
