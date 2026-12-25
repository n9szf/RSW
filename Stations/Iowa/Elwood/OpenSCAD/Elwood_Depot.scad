// =====================================================================
//  MILWAUKEE ROAD - ELWOOD, IOWA DEPOT
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 12939.
//  ESTIMATE: every size (by eye, about 42 x 22 ft), the sides that no photograph shows, rooms, colours (black and white photographs; drawn in Milwaukee standard light gray).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STONE = "#7C776C"; COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.4; WAIN = 2.1;
blocks = [[0, 42, 0, 22, 12.6, 0.56, 1, 4, 0], [19, 10, 13, 11.8, 9.96, 0.5, 5, 0, 1]];
wins  = [[37, 1, 2.8, 6, 3.6, 0], [8, 3, 2.8, 6, 3.6, 0], [4.4, 0, 2.8, 6, 3.6, 0], [30, 0, 2.8, 6, 3.6, 0], [21.815, 1, 2.7, 4.56, 3.8, 1], [26.185, 1, 2.7, 4.56, 3.8, 1], [23.55, 2, 1.7, 4.56, 3.8, 1], [23.55, 3, 1.7, 4.56, 3.8, 1]];
doors = [[11, 2, 6, 8, 2, 0], [32, 1, 3.2, 7.2, 0, 0], [10, 1, 6.5, 7.8, 2, 0], [10, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[24, 11, 23.5]], plat = [-8, 58, 12, 0.5], main = 0, rooms = [[0, 19, 3], [19, 10, 1], [29, 13, 0]]);
paint("trim") for (x = [18.9, 28.75]) fbox(x, 24.52, 0.5, 0.35, 0.35, 9.46);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 12.8, 7, "ELWOOD");
for (s = [0, 1], x = [2, 17, 31, 40]) if (s == 0 || abs(x - 24) > 5.4) g_brk(blocks[0], s, x, x, 1, 9.76, 3.28, 1.8);
for (e = [2, 3]) x_rake(blocks[0], e);
