// =====================================================================
//  MILWAUKEE ROAD - LANTRY, S.D. DEPOT (now at 1880 Town, near Murdo)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 24 June 2010; another small building called the Lantry depot on 26 June 2010.
//  ESTIMATE: every size (by eye, about 44 x 22 ft), the left-hand end, town side, rooms, colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.6; WAIN = 2.1;
blocks = [[0, 44, 0, 22, 12.8, 0.62, 1, 3.8, 0], [18.5, 11, 13, 11.8, 10.044, 0.5, 5, 0, 1]];
wins  = [[38, 1, 2.8, 6, 3.6, 0], [8, 3, 2.8, 6, 3.6, 0], [16, 3, 2.8, 6, 3.6, 0], [38, 0, 2.8, 6, 3.6, 0], [24, 0, 2.8, 6, 3.6, 0], [21.585, 1, 2.7, 4.644, 3.8, 1], [26.415, 1, 2.7, 4.644, 3.8, 1], [23.55, 2, 1.7, 4.644, 3.8, 1], [23.55, 3, 1.7, 4.644, 3.8, 1]];
doors = [[9.5, 1, 7, 8.6, 2, 0], [9.5, 0, 7, 8.6, 2, 0], [33.5, 1, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 60, 12, 0.5], main = 0, rooms = [[0, 19, 3], [19, 11, 1], [30, 14, 0]]);
paint("trim") for (x = [18.4, 29.25]) fbox(x, 24.52, 0.5, 0.35, 0.35, 9.544);
for (s = [0, 1], x = [2, 16, 42]) if (s == 0 || abs(x - 24) > 5.9) g_brk(blocks[0], s, x, x, 1, 9.844, 3.116, 1.71);
for (e = [2, 3]) x_rake(blocks[0], e);
