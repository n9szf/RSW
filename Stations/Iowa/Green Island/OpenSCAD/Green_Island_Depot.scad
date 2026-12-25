// =====================================================================
//  MILWAUKEE ROAD - GREEN ISLAND, IA DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Green Island 1960 (three photos)
//  The photographs show: gable depot with a two-storey signal tower in the middle of the track side, two windows in the end.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 30 x 24 + 28 x 24 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 30, 0, 24, 13, 0.55, 5, 3, 0], [30, 28, 0, 24, 12.5, 0.5, 5, 3, 0]];
wins   = [[15, 1, 2.8, 6, 3.9, 0], [21, 1, 2.8, 6, 3.9, 0], [47.2, 1, 2.8, 5.9, 3.9, 1], [16, 2, 2.8, 6, 3.9, 0], [7, 2, 2.8, 6, 3.9, 0], [12, 3, 2.8, 6, 3.9, 1], [15, 0, 2.8, 6, 3.9, 0], [44, 0, 2.8, 5.9, 3.9, 1]];
doors  = [[7, 1, 3.2, 7, 0, 0], [53, 1, 7, 8, 2, 1], [53, 0, 7, 8, 2, 1]];
bays   = [];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[16, 12, 22.6]],
      plat  = [-8, 74, 12, 0.6],
      main  = 0, rooms = [[0, 24, 0], [24, 6, 1]]);
x_roof(blocks[0], 1, 3, 3, [blocks[1]], true, true);
x_eave(blocks[0], 2, 29);
x_rake(blocks[0], 2);
x_roof(blocks[1], 1, 0, 3, [blocks[0]], false, true);
x_eave(blocks[1], 32, 57);
x_rake(blocks[1], 3);
x_sqtower(30, 18, 12, 10, 12.5, 21.5);
