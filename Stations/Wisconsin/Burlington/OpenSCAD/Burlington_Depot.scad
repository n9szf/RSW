// =====================================================================
//  MILWAUKEE ROAD - BURLINGTON, WIS. DEPOT (standing in 1962; building date not found)
//  Rib Side Works, 23 Dec 2026.  Drawn from photographs.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection 18 Jan 1951 and two of 29 Sept 1962: both ends and the track side.
//  ESTIMATE: every size (by eye, about 72 x 26 ft), exact places of openings, town side, rooms, colours.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6"; DEPOT_BRACKETS = false; GABLE_OUT = 3; WAIN = 1.9;
L = 72; W = 26; C = 25;
blocks = [[0, L, 0, W, 12, 0.42, 1, 4.2, 0], [C - 5.5, 11, 15, 14, 10.2, 0.5, 5, 0, 1]];     // the second block is the square bay
wins  = concat([for (s = [0, 1], x = [13.5, 39.5]) [x, s, 2.8, 6, 3.6, 0]], [for (y = [7, 19.5]) [y, 2, 2.8, 6, 3.6, 0]], [for (k = [-2.3, 2.3]) [C + k, 1, 2.6, 5.4, 3.8, 1]], [[27.6, 2, 1.8, 5.4, 3.8, 1], [27.6, 3, 1.8, 5.4, 3.8, 1]]);
doors = [[7, 1, 3.2, 7, 0, 0], [34, 1, 3.2, 7, 0, 0], [47, 1, 3.6, 7.4, 0, 0], [60, 1, 7, 8, 2, 0], [60, 0, 7, 8, 2, 0], [22, 0, 3.2, 7, 0, 0], [13, 3, 6.5, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, chims = [[15, 13, 23], [37, 13, 23]], plat = [-8, 88, 12, 0.5], main = 0, rooms = [[0, 19, 4], [19, 11.5, 1], [30.5, 11, 0], [41.5, 30.5, 3]]);
paint("trim") for (x = [C - 5.6, C + 5.25]) fbox(x, 28.72, 0.5, 0.35, 0.35, 9.8);
g_at(C, 29, 1) g_cross(7, 10, 14.2, 5.5, 10, 10, 13, 0, 1.1);     // the bay has a small gable of its own
module board(e, z, w, name) if (DEPOT_ROOF) on_face(blocks[0], W / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(1.5), ft(0.25)]); paint("walls") translate([0, ft(z + 0.35), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(0.85)]) text(name, size = 10, halign = "center"); }
board(2, 12.6, 9, "BURLINGTON"); board(3, 12.6, 9, "BURLINGTON");
for (s = [0, 1], x = [2, 17, 33, 43, 53, 66, 70]) g_brk(blocks[0], s, x, x, 1, 9.6, 3.4, 1.7);
