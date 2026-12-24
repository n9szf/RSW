// =====================================================================
//  MILWAUKEE ROAD - HOLMQUIST, S.D. DEPOT (now a farmhouse at Bristol)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Flickr album "South Dakota Milwaukee Depots" (89330988@N04): 29 June 2010.
//  ESTIMATE: every size (by eye, about 56 x 24 ft) and nearly all openings: the building is a house now and a tree hides one end. Only the roof, length and overhang follow the photograph; colours (drawn in Milwaukee standard light gray; the building has been repainted since).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.6; WAIN = 2.1;
blocks = [[0, 56, 0, 24, 12.6, 0.5, 1, 3.8, 0], [23.5, 11, 14, 12.8, 10.3, 0.5, 5, 0, 1]];
wins  = [[6, 1, 2.8, 6, 3.6, 0], [20, 1, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [22, 0, 2.8, 6, 3.6, 0], [26.585, 1, 2.7, 4.9, 3.8, 1], [31.415, 1, 2.7, 4.9, 3.8, 1], [25.55, 2, 1.7, 4.9, 3.8, 1], [25.55, 3, 1.7, 4.9, 3.8, 1]];
doors = [[11, 1, 3.2, 7.2, 0, 0], [42, 1, 6.5, 7.8, 2, 0], [42, 0, 6.5, 7.8, 2, 0], [54, 1, 3.2, 7, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[24, 12, 23.5]], plat = [-8, 72, 12, 0.5], main = 0, rooms = [[0, 18, 0], [18, 11, 1], [29, 27, 3]]);
paint("trim") for (x = [23.4, 34.25]) fbox(x, 26.52, 0.5, 0.35, 0.35, 9.8);
for (s = [0, 1], x = [2, 15, 37, 48, 51]) if (s == 0 || abs(x - 29) > 5.9) g_brk(blocks[0], s, x, x, 1, 10.1, 3.116, 1.71);
for (e = [2, 3]) x_rake(blocks[0], e);
