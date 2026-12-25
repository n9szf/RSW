// =====================================================================
//  MILWAUKEE ROAD - HIGHLAND CENTER, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 14705.
//  ESTIMATE: every size (by eye, about 52 x 22 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C"; COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.8; WAIN = 2.1;
blocks = [[0, 52, 0, 22, 13.8, 0.62, 1, 4, 0], [30, 10, 13, 11.8, 10.92, 0.5, 5, 0, 1]];
wins  = [[28, 1, 2.8, 6, 3.6, 0], [47, 1, 2.8, 6, 3.6, 0], [8, 3, 2.8, 6, 3.6, 0], [6.4, 0, 2.8, 6, 3.6, 0], [30, 0, 2.8, 6, 3.6, 0], [32.815, 1, 2.7, 5.52, 3.8, 1], [37.185, 1, 2.7, 5.52, 3.8, 1], [23.55, 2, 1.7, 5.52, 3.8, 1], [23.55, 3, 1.7, 5.52, 3.8, 1]];
doors = [[9, 2, 5.6, 8.4, 2, 0], [42, 1, 3.2, 7.2, 0, 0], [22.5, 1, 3.4, 7.2, 0, 0], [12, 1, 6.5, 7.8, 2, 0], [12, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[36, 11, 25.5]], plat = [-8, 68, 12, 0.5], main = 0, rooms = [[0, 27, 3], [27, 12, 1], [39, 13, 0]]);
paint("trim") for (x = [29.9, 39.75]) fbox(x, 24.52, 0.5, 0.35, 0.35, 10.42);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 11.6, 10, "HIGHLAND CENTER");
module fringe(e, z) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { h = blocks[0][3] / 2; paint("trim") { translate([-ft(h), ft(z), 0]) cube([ft(2 * h), ft(0.3), ft(0.2)]); for (u = [-h + 0.4 : 0.8 : h]) translate([ft(u), ft(z + 0.05), 0]) linear_extrude(ft(0.17)) polygon([[-ft(0.4), 0], [ft(0.4), 0], [0, -ft(0.7)]]); }
    paint("walls") for (u = [-h + 0.5 : 1.1 : h]) translate([ft(u - 0.11), ft(z + 0.3), 0]) cube([ft(0.22), ft(max(0.2, blocks[0][4] - z + blocks[0][5] * (h - abs(u)) - 0.5)), ft(0.13)]); }
for (e = [2, 3]) fringe(e, 13.4);
for (s = [0, 1], x = [2, 18, 31, 50]) if (s == 0 || abs(x - 35) > 5.4) g_brk(blocks[0], s, x, x, 1, 10.72, 3.28, 1.8);
for (e = [2, 3]) x_rake(blocks[0], e);
