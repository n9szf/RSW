// =====================================================================
//  MILWAUKEE ROAD - THUNDER HAWK, S.D. DEPOT WITH FREIGHT HOUSE (now two buildings on a ranch in North Dakota)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 27 June 2010: the depot and the freight house, now apart.
//  ESTIMATE: every size (by eye); that the freight house stood against the freight end, in line with the depot (the two are apart today); the big door in its end is wider now than a railroad door; the sides that the photographs do not show, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_BRACKETS = false; GABLE_OUT = 3.6; WAIN = 2.1; COL_STUC = "#BDBDB6"; COL_STONE = "#7C776C";
// block 0 the depot, block 1 the freight house added later, block 2 the bay
blocks = [[0, 50, 0, 22, 12.8, 0.6, 5, 4, 0], [-27.5, 28, -1, 24, 12.6, 0.6, 5, 3.6, 0], [20.5, 13, 13, 11.6, 10, 0.5, 5, 0, 1]];
wins  = [[44, 1, 2.8, 6, 3.6, 0], [17, 1, 2.8, 6, 3.6, 0], [7, 3, 2.8, 6, 3.6, 0], [16, 3, 2.8, 6, 3.6, 0], [22.6, 1, 2.5, 5, 4, 2], [25.6, 1, 2.5, 5, 4, 2], [28.5, 1, 2.5, 5, 4, 2], [31.4, 1, 2.5, 5, 4, 2], [23.4, 2, 1.6, 5, 4, 2], [23.4, 3, 1.6, 5, 4, 2], [44, 0, 2.8, 6, 3.6, 0], [28, 0, 2.8, 6, 3.6, 0]];
doors = [[38, 1, 3.2, 7.2, 0, 0], [9, 1, 6.5, 7.8, 2, 0], [9, 0, 6.5, 7.8, 2, 0], [11, 2, 8, 8.6, 2, 1], [-12, 1, 3.2, 7.2, 0, 1], [-14, 0, 7, 8, 2, 1]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[30, 11, 24.5]], plat = [-34, 92, 12, 0.5], main = 0, rooms = [[0, 20.5, 3], [20.5, 13, 1], [33.5, 16.5, 0]]);
x_roof(blocks[0], 1, 2, 3.6, [blocks[1]]);
x_roof(blocks[1], 1, 3.2, 0, [blocks[0]], true, false);
for (s = [0, 1]) { for (x = [4.5, 14, 35.5, 48]) g_brk(blocks[0], s, x, x, 1, 9.8, 3, 1.8); for (x = [-25, -18, -5]) g_brk(blocks[1], s, x, x, 1, 9.84, 3, 1.8); }
paint("trim") for (x = [20.4, 33.25]) fbox(x, 24.32, 0.5, 0.35, 0.35, 9.4);
paint("platform") fbox(-34, 22, 0, 34, 1.1, 0.49);
