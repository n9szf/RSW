// =====================================================================
//  MILWAUKEE ROAD - CANTON, MINN. DEPOT (standing in 1954)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 25 July 1954.
//  ESTIMATE: every size (by eye), the left-hand end, town side, rooms, colours (black and white photograph).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#8E8676"; COL_TRIM = "#4E4638"; COL_STONE = "#5F584B"; COL_STUC = "#8E8676"; DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[27, 30, -8, 30, 13.2, 0.58, 5, 3.6, 0], [0, 27.5, 0, 22, 12.6, 0.42, 5, 3.6, 0]];
wins  = [[31, 1, 2.8, 6, 3.8, 0], [22.5, 1, 2.8, 4.6, 5.2, 1], [1, 3, 2.8, 6, 3.8, 0], [13, 3, 2.8, 6, 3.8, 0], [36, 0, 2.8, 6, 3.8, 0], [48, 0, 2.8, 6, 3.8, 0]];
doors = [[8, 1, 6.5, 8.6, 2, 1], [8, 0, 6.5, 8.6, 2, 1], [42, 0, 3.4, 7.4, 0, 0], [53.6, 1, 3.4, 7.4, 0, 0]];
bays  = [[43, 1, 12, 3, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[42, 7, 25], [16, 11, 21]], plat = [-8, 74, 12, 0.5], main = 0, rooms = [[0, 9, 4], [9, 12, 1], [21, 9, 0]]);
g_band(blocks, wins, doors, bays, 3.3, [0, 1]);
x_roof(blocks[0], 0, 3.6, 3.6, [blocks[1]]);
x_roof(blocks[1], 0, 3.6, 14, [blocks[0]]);
for (x = [2, 13, 25]) g_brk(blocks[1], 1, x, x, 1, 10.4, 3, 2.4);
for (x = [34.5, 51.5]) g_brk(blocks[0], 1, x, x, 1, 10, 3, 2.4);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
on_face(blocks[1], 11, 2) paint("trim") translate([-ft(4), ft(9.3), 0]) cube([ft(8), ft(1.3), ft(0.25)]);
on_face(blocks[1], 11, 2) paint("walls") translate([0, ft(9.6), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(7), ft(0.75)]) text("CANTON", size = 10, halign = "center");
