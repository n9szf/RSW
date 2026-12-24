// =====================================================================
//  MILWAUKEE ROAD - PLATTEVILLE, WIS. DEPOT (end of the branch; standing in 1934 and 1948; building date not found)
//  Rib Side Works, 23 Dec 2026.  Drawn from photographs.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection 17 Apr 1934 and two of 25 Apr 1948: both ends and the track side.
//  ESTIMATE: every size (by eye, about 64 x 22 ft), town side, rooms, colours (light above, dark below, as in 1948).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#C9C4B4"; COL_STUC = "#C9C4B4"; COL_STONE = "#8A8272"; DEPOT_BRACKETS = false; GABLE_OUT = 3; WAIN = 2.6;
L = 64; W = 22; C = 38.5;
blocks = [[0, L, 0, W, 12, 0.5, 1, 4.5, 0], [C - 5, 10, 12, 12.6, 9.9, 0.5, 5, 0, 1]];     // the second block is the square bay
wins  = concat([for (s = [0, 1]) [57.5, s, 2.8, 6, 3.7, 0]], [for (y = [6, 16]) [y, 3, 2.8, 6, 3.7, 0]], [for (k = [-2.1, 2.1]) [C + k, 1, 2.6, 5.2, 3.9, 1]], [[23.3, 2, 1.5, 5.2, 3.9, 1], [23.3, 3, 1.5, 5.2, 3.9, 1]]);
doors = [[50, 1, 3.2, 7.2, 0, 0], [31, 1, 3.2, 7.2, 0, 0], [13, 1, 6.5, 7.8, 2, 0], [13, 0, 6.5, 7.8, 2, 0], [11, 2, 5.5, 8, 2, 0], [48, 0, 3.2, 7.2, 0, 0]];
depot(blocks = blocks, wins = wins, doors = doors, chims = [[46.5, 11, 23]], plat = [-6, 78, 12, 0.5], main = 0, rooms = [[0, 28.5, 3], [28.5, 15.5, 1], [44, 20, 0]]);
paint("trim") for (x = [C - 5.1, C + 4.75]) fbox(x, 24.32, 0.5, 0.35, 0.35, 9.5);
g_band(blocks, wins, doors, [], 3.2, [0, 1]);
paint("trim") fbox(-3, 7, 0.4, 3, 8, 0.9);     // landing at the end freight door
// roof sign
if (DEPOT_ROOF) translate([ft(24.5), ft(12.6), 0]) { paint("trim") { for (x = [1, 8.7, 16.3, 24]) translate([ft(x), -ft(0.3), ft(15.8)]) cube([ft(0.3), ft(0.3), ft(5.5)]); translate([0, 0, ft(18.2)]) cube([ft(25.3), ft(0.3), ft(3.4)]); }
    paint("walls") translate([ft(0.25), ft(0.2), ft(18.45)]) cube([ft(24.8), ft(0.2), ft(2.9)]);
    paint("trim") translate([ft(12.65), ft(0.38), ft(19)]) rotate([90, 0, 180]) linear_extrude(ft(0.12)) resize([ft(23), ft(1.8)]) text("C M ST P & P RAILWAY STATION", size = 10, halign = "center"); }
module board(e, z, w, name) if (DEPOT_ROOF) on_face(blocks[0], W / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(1.5), ft(0.25)]); paint("walls") translate([0, ft(z + 0.35), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(0.85)]) text(name, size = 10, halign = "center"); }
board(2, 13, 8.5, "PLATTEVILLE"); board(3, 13, 8.5, "PLATTEVILLE");
for (s = [0, 1], x = [2, 8, 18, 26, 46.5, 54, 62]) g_brk(blocks[0], s, x, x, 1, 9.5, 3.6, 1.9);
