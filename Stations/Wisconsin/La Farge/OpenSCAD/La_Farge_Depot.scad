// =====================================================================
//  MILWAUKEE ROAD - LA FARGE, WIS. DEPOT (Kickapoo Valley line; standing in 1938)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 19 April 1938 and 15 Oct 1938.
//  ESTIMATE: every size (by eye, about 56 x 22 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#8E8676"; COL_TRIM = "#57503F"; COL_STUC = "#8E8676";
DEPOT_BRACKETS = false; GABLE_OUT = 4; WAIN = 2.1;
blocks = [[0, 56, 0, 22, 13.4, 0.52, 1, 4.8, 0], [25.5, 11, 13, 12, 10.504, 0.5, 5, 0, 1]];
wins  = [[51, 1, 2.8, 6, 3.6, 0], [14, 3, 2.8, 6, 3.6, 0], [50, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [28.585, 1, 2.7, 5.104, 3.8, 1], [33.415, 1, 2.7, 5.104, 3.8, 1], [23.65, 2, 1.7, 5.104, 3.8, 1], [23.65, 3, 1.7, 5.104, 3.8, 1]];
doors = [[43.8, 1, 3.2, 7.2, 0, 0], [21.5, 1, 3.2, 7.2, 0, 0], [12.5, 1, 6.5, 7.8, 2, 0], [12.5, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[37, 11, 25]], plat = [-10, 78, 14, 1.4], main = 0, rooms = [[0, 24.5, 3], [24.5, 13.5, 1], [38, 18, 0]]);
paint("trim") for (x = [25.4, 36.25]) fbox(x, 24.72, 0.5, 0.35, 0.35, 10.004);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 14, 8, "LA FARGE");
for (s = [0, 1], x = [2, 8, 17, 24, 39, 47, 54]) if (s == 0 || abs(x - 31) > 5.9) g_brk(blocks[0], s, x, x, 1, 10.304, 3.936, 2.16);
for (e = [2, 3]) x_rake(blocks[0], e);
