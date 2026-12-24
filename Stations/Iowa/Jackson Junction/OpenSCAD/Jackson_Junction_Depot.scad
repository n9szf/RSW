// =====================================================================
//  MILWAUKEE ROAD - JACKSON JUNCTION, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Jackson Junction 1948
//  The photographs show: two-storey gable depot with a one-storey wing, one big chimney.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 34 x 26 + 32 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[32, 34, 0, 26, 21, 0.5, 5, 3, 0], [0, 32, 2, 24, 12.5, 0.45, 5, 2.5, 0]];
wins   = [[60, 1, 2.8, 6, 3.9, 0], [36, 1, 2.8, 6, 3.9, 0], [59, 1, 2.8, 4.3, 14, 0], [50, 1, 2.8, 4.3, 14, 0], [39, 1, 2.8, 4.3, 14, 0], [8, 1, 2.8, 6, 3.9, 1], [19, 3, 2.8, 4.6, 14, 0], [8, 3, 2.8, 4.6, 14, 0], [21, 3, 2.8, 6, 3.9, 0], [15, 3, 2.8, 6, 3.9, 0], [5, 3, 2.8, 6, 3.9, 0], [40.5, 0, 2.8, 6, 3.9, 0], [40.5, 0, 2.8, 4.3, 14, 0], [57.5, 0, 2.8, 6, 3.9, 0], [57.5, 0, 2.8, 4.3, 14, 0], [8, 0, 2.8, 6, 3.9, 1]];
doors  = [[42, 1, 3.2, 7, 0, 0], [22, 1, 7, 8, 2, 1], [10, 3, 3.2, 7, 0, 0], [14, 2, 7, 8, 2, 1], [22, 0, 7, 8, 2, 1]];
bays   = [[51, 1, 8, 2.5, 0]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[48, 13, 30.5]],
      plat  = [-8, 82, 12, 0.6],
      main  = 0, rooms = [[0, 15.05, 3], [15.05, 9.62, 1], [24.67, 9.33, 0]]);
x_roof(blocks[0], 1, 3, 3, [blocks[1]], true, true);
x_eave(blocks[0], 34, 65);
x_rake(blocks[0], 3);
x_roof(blocks[1], 1, 3, 0, [blocks[0]], true, false);
x_eave(blocks[1], 2, 31);
x_rake(blocks[1], 2);
x_band(blocks, wins, doors, bays, 3.4);
x_floor2(blocks[0], 12);
x_lid(blocks, bays);
