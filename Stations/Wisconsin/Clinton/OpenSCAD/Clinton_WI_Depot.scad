// =====================================================================
//  MILWAUKEE ROAD - CLINTON, WI DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Lake States Railway Historical Association, F.R. Ritzman Collection, CMStP&P Structures: Clinton Junction 1947, 1953 and 1961 (nine photos); also a postcard
//  The photographs show: brick depot, tall gabled part with a lower wing in line; the interlocking tower beside it is not modelled.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 46 x 26 + 40 x 22 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: brick, default colour; dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 3;   // the roof runs this far past the end walls
blocks = [[0, 46, 0, 26, 14, 0.6, 5, 3, 2], [46, 40, 4, 22, 13, 0.55, 5, 2, 2]];
wins   = [[18, 1, 2.8, 6, 3.9, 0], [50, 1, 2.8, 6, 3.9, 1], [13, 2, 2.2, 3.6, 14.4, 0], [13, 2, 2.8, 6, 3.9, 0], [20, 3, 2.8, 6, 3.9, 1], [10, 3, 2.8, 6, 3.9, 1], [23, 0, 2.8, 6, 3.9, 0], [38.33, 0, 2.8, 6, 3.9, 0], [56, 0, 2.8, 6, 3.9, 1]];
doors  = [[8, 1, 7, 8, 2, 0], [38, 1, 3.2, 7, 0, 0], [58, 1, 3.2, 7, 0, 1], [74, 1, 7, 8, 2, 1], [8, 0, 7, 8, 2, 0], [74, 0, 7, 8, 2, 1]];
bays   = [[28, 1, 9, 2.5, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays,
      chims = [[20, 13, 24.8], [40, 13, 24.8], [64, 15, 22.05]],
      plat  = [-8, 102, 12, 0.6],
      main  = 0, rooms = [[0, 23.05, 3], [23.05, 10.95, 1], [34, 12, 0]]);
x_roof(blocks[0], 1, 3, 3, [blocks[1]], true, true);
x_roof(blocks[1], 1, 0, 3, [blocks[0]], false, true);
