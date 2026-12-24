// =====================================================================
//  MILWAUKEE ROAD - CALAMINE, WIS. DEPOT (Mineral Point line; standing in 1942)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 13 Aug 1942.
//  ESTIMATE: every size (by eye, about 40 x 20 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; COL_STUC = "#D3D0C6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.6; WAIN = 2.1;
blocks = [[0, 40, 0, 20, 12.4, 0.55, 1, 4.6, 0], [15.5, 10, 12, 10.9, 9.47, 0.5, 5, 0, 1]];
wins  = [[11, 3, 2.8, 6, 3.6, 0], [34, 1, 2.8, 6, 3.6, 0], [34, 0, 2.8, 6, 3.6, 0], [18, 0, 2.8, 6, 3.6, 0], [18.315, 1, 2.7, 4.07, 3.8, 1], [22.685, 1, 2.7, 4.07, 3.8, 1], [21.6, 2, 1.7, 4.07, 3.8, 1], [21.6, 3, 1.7, 4.07, 3.8, 1]];
doors = [[28.5, 1, 3.2, 7.2, 0, 0], [9, 1, 6.5, 7.8, 2, 0], [9, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[29, 10, 23]], plat = [-8, 56, 12, 0.5], main = 0, rooms = [[0, 15, 3], [15, 11, 1], [26, 14, 0]]);
paint("trim") for (x = [15.4, 25.25]) fbox(x, 22.62, 0.5, 0.35, 0.35, 8.97);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 13, 7.5, "CALAMINE");
for (s = [0, 1], x = [2, 6, 14, 26, 31, 38]) if (s == 0 || abs(x - 20.5) > 5.4) g_brk(blocks[0], s, x, x, 1, 9.27, 3.772, 2.07);
for (e = [2, 3]) x_rake(blocks[0], e);
