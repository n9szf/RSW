// =====================================================================
//  MILWAUKEE ROAD - SCENIC, S.D. DEPOT WITH FREIGHT HOUSE (now two buildings, in and west of the town)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 25 June 2010: the depot and the freight house, now apart.
//  ESTIMATE: every size (by eye); that the freight house stood against the freight end, in line with the depot (the two are apart today); the sides that the photographs do not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 3.6; WAIN = 2.1; COL_STUC = "#BDBDB6"; COL_STONE = "#7C776C";
// block 0 the depot, block 1 the freight house added later, block 2 the bay
blocks = [[0, 58, 0, 22, 12.6, 0.58, 5, 3.8, 0], [57.5, 30, -1, 24, 12.2, 0.58, 5, 3.4, 0], [13, 11, 13, 10.8, 9.9, 0.5, 5, 0, 1]];
wins  = [[4, 1, 2.8, 6, 3.6, 0], [28, 1, 2.8, 6, 3.6, 0], [35, 1, 2.8, 6, 3.6, 0], [15.2, 1, 2.4, 5, 4, 2], [18.5, 1, 2.4, 5, 4, 2], [21.8, 1, 2.4, 5, 4, 2], [8, 2, 2.8, 6, 3.6, 0], [16, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [24, 0, 2.8, 6, 3.6, 0]];
doors = [[9.6, 1, 3.2, 7.2, 0, 0], [47, 1, 9, 8, 2, 0], [46, 0, 7, 8, 2, 0], [12, 3, 10, 8.8, 2, 1], [74, 0, 7, 8, 2, 1]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[21, 11, 23.5]], plat = [-8, 104, 12, 0.5], main = 0, rooms = [[0, 12.5, 0], [12.5, 12.75, 1], [25.25, 32.75, 3]]);
x_roof(blocks[0], 1, 3.6, 2, [blocks[1]]);
x_roof(blocks[1], 1, 0, 3, [blocks[0]], false, true);
for (s = [0, 1]) { for (x = [2, 26, 31.5, 40, 54]) g_brk(blocks[0], s, x, x, 1, 9.796, 3, 1.8); for (x = [62, 73, 85]) g_brk(blocks[1], s, x, x, 1, 9.628, 3, 1.8); }
paint("trim") for (x = [12.9, 23.75]) fbox(x, 23.52, 0.5, 0.35, 0.35, 9.3);
