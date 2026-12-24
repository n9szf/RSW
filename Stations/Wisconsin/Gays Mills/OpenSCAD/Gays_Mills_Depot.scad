// =====================================================================
//  MILWAUKEE ROAD - GAYS MILLS, WIS. DEPOT (Kickapoo Valley line; standing in 1938)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 15 Oct 1938.
//  ESTIMATE: every size (by eye, about 50 x 22 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#8E8676"; COL_TRIM = "#57503F"; COL_STUC = "#8E8676";
DEPOT_BRACKETS = false; GABLE_OUT = 4; WAIN = 2.1;
blocks = [[0, 50, 0, 22, 13, 0.55, 1, 4.8, 0], [17.5, 11, 13, 12, 9.96, 0.5, 5, 0, 1]];
wins  = [[7, 2, 2.8, 6, 3.6, 0], [5.5, 1, 2.8, 6, 3.6, 0], [6, 0, 2.8, 6, 3.6, 0], [18, 0, 2.8, 6, 3.6, 0], [20.585, 1, 2.7, 4.56, 3.8, 1], [25.415, 1, 2.7, 4.56, 3.8, 1], [23.65, 2, 1.7, 4.56, 3.8, 1], [23.65, 3, 1.7, 4.56, 3.8, 1]];
doors = [[12.5, 1, 3.2, 7.2, 0, 0], [30.5, 1, 3.2, 7.2, 0, 0], [40, 1, 6.5, 7.8, 2, 0], [40, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[16, 11, 25]], plat = [-8, 66, 12, 0.5], main = 0, rooms = [[0, 17, 0], [17, 12.5, 1], [29.5, 20.5, 3]]);
paint("trim") for (x = [17.4, 28.25]) fbox(x, 24.72, 0.5, 0.35, 0.35, 9.46);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 13.6, 8.5, "GAYS MILLS");
for (s = [0, 1], x = [2, 9, 15.5, 33, 46]) if (s == 0 || abs(x - 23) > 5.9) g_brk(blocks[0], s, x, x, 1, 9.76, 3.936, 2.16);
for (e = [2, 3]) x_rake(blocks[0], e);
// fan of sticks in the gable
if (DEPOT_ROOF) for (e = [2, 3]) on_face(blocks[0], 11, e) paint("trim") { for (a = [-60 : 20 : 60]) translate([0, ft(15.6), 0]) rotate(a) translate([-ft(0.12), 0, 0]) cube([ft(0.24), ft(2.6 - abs(a) / 45), ft(0.2)]); translate([-ft(3.4), ft(15.4), 0]) cube([ft(6.8), ft(0.25), ft(0.22)]); }
