// =====================================================================
//  MILWAUKEE ROAD - AMANA, IOWA DEPOT (still there in the 2000s)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: University of Iowa, John P. Vander Maas Railroadiana Collection (Iowa Heritage), photograph 13281; web photographs of 1974, 2004 and later, both ends and the track side.
//  ESTIMATE: every size (by eye, about 58 x 24 ft), town side, rooms, exact openings. Drawn in the light and dark paint of the 1974 photograph; it was red-orange later.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; COL_STUC = "#D3D0C6";
DEPOT_BRACKETS = false; GABLE_OUT = 3; WAIN = 2.1;
blocks = [[0, 58, 0, 24, 13.4, 0.52, 1, 4.2, 0], [13, 11, 14, 12.6, 10.816, 0.5, 5, 0, 1]];
wins  = [[15.5, 2, 2.8, 6, 3.6, 0], [5, 1, 2.8, 6, 3.6, 0], [22, 0, 2.8, 6, 3.6, 0], [9, 0, 2.8, 6, 3.6, 0], [26, 1, 2.8, 6, 3.6, 0], [16.085, 1, 2.7, 5.416, 3.8, 1], [20.915, 1, 2.7, 5.416, 3.8, 1], [25.45, 2, 1.6, 5.416, 3.8, 1], [25.45, 3, 1.6, 5.416, 3.8, 1]];
doors = [[7.5, 2, 3.2, 7.2, 0, 0], [11, 1, 3.2, 7.2, 0, 0], [11, 3, 6, 8, 2, 0], [45, 1, 6.5, 7.8, 2, 0], [45, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[20, 12, 24]], plat = [-8, 74, 12, 0.5], main = 0, rooms = [[0, 14, 0], [14, 12, 1], [26, 32, 3]]);
paint("trim") for (x = [12.9, 23.75]) fbox(x, 26.32, 0.5, 0.35, 0.35, 10.316);
g_band(blocks, wins, doors, bays, 3.2, [0, 1]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 13, 7, "AMANA");
board(3, 13, 7, "AMANA");
for (s = [0, 1], x = [2, 29, 38, 52, 56]) if (s == 0 || abs(x - 18.5) > 5.9) g_brk(blocks[0], s, x, x, 1, 10.616, 3.444, 1.89);
for (e = [2, 3]) x_rake(blocks[0], e);
