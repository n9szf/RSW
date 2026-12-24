// =====================================================================
//  MILWAUKEE ROAD - WHITE LAKE, SD DEPOT
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the stand-in it replaces is in Notes.
//  EVIDENCE: photographs.  Flickr, album 'South Dakota Milwaukee Depots' (user 89330988@N04): White Lake (used as a barn)
//  The photographs show: two-storey gable block with a one-storey wing in front whose roof is slightly clipped.
//  ESTIMATE: every size (scaled by eye against doors and windows; about 34 x 24 + 26 x 28 ft), the town side, what the photographs hide, and the rooms.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photograph)
WAIN = 2.1;
GABLE_OUT = 2;   // the roof runs this far past the end walls
blocks = [[0, 34, 4, 24, 12.5, 0.42, 5, 2, 0], [34, 26, 0, 28, 20.5, 0.42, 5, 1.5, 0]];
wins   = [[24, 1, 2.8, 6, 3.9, 0], [39, 1, 2.8, 4.6, 14, 1], [50, 1, 2.8, 4.6, 14, 1], [56, 1, 2.8, 4.6, 14, 1], [20, 2, 2.8, 6, 3.9, 0], [20, 3, 2.8, 6, 3.9, 1], [8, 3, 2.8, 6, 3.9, 1], [20, 3, 2.8, 4.6, 14, 1], [8, 3, 2.8, 4.6, 14, 1], [25.5, 0, 2.8, 6, 3.9, 0], [47, 0, 2.8, 6, 3.9, 1], [47, 0, 2.8, 4.6, 14, 1]];
doors  = [[12, 1, 7, 8, 2, 0], [42, 1, 3.2, 7, 0, 1], [13, 2, 3.2, 7, 0, 0], [12, 0, 7, 8, 2, 0]];
bays   = [[50, 1, 8, 2.5, 1]];
depot(blocks = blocks, pavs = [], wins = wins, doors = doors, bays = bays,
      chims = [[46, 14, 29.38]],
      plat  = [-8, 76, 12, 0.6],
      main  = 1, rooms = [[0, 11.67, 0], [11.67, 14.33, 1]]);
difference() { x_jroof(blocks[0]); fbox(blocks[1][0] + 0.02, -9, 0, blocks[1][1] - 0.04, 99, 99); }
x_eave(blocks[0], 2, 33);
x_roof(blocks[1], 1, 0, 2, [blocks[0]], true, true);
x_floor2(blocks[1], 12);
x_lid(blocks, bays);
