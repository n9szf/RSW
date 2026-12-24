// =====================================================================
//  MILWAUKEE ROAD - SHIRLAND, ILL. DEPOT (standing in 1950)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 13 Oct 1950 and one undated.
//  ESTIMATE: every size (by eye, about 50 x 24 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; COL_STUC = "#D3D0C6";
DEPOT_BRACKETS = false; GABLE_OUT = 2.6; WAIN = 2.1;
blocks = [[0, 50, 0, 24, 12.4, 0.5, 1, 4, 0], [28.5, 11, 14, 12.8, 10, 0.5, 5, 0, 1]];
wins  = [[44, 1, 2.8, 6, 3.6, 0], [26, 1, 2.8, 6, 3.6, 0], [44, 0, 2.8, 6, 3.6, 0], [24, 0, 2.8, 6, 3.6, 0], [12, 3, 2.8, 6, 3.6, 0], [31.585, 1, 2.7, 4.6, 3.8, 1], [36.415, 1, 2.7, 4.6, 3.8, 1], [25.55, 2, 1.7, 4.6, 3.8, 1], [25.55, 3, 1.7, 4.6, 3.8, 1]];
doors = [[10, 1, 7, 7.8, 2, 0], [20, 1, 3.2, 7.2, 0, 0], [10, 0, 7, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[31, 12, 22.5]], plat = [-8, 66, 12, 0.5], main = 0, rooms = [[0, 28, 3], [28, 12, 1], [40, 10, 0]]);
paint("trim") for (x = [28.4, 39.25]) fbox(x, 26.52, 0.5, 0.35, 0.35, 9.5);
g_band(blocks, wins, doors, bays, 3.1, [0, 1]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 12.8, 7.5, "SHIRLAND");
for (s = [0, 1], x = [2, 16, 24, 42, 48]) if (s == 0 || abs(x - 34) > 5.9) g_brk(blocks[0], s, x, x, 1, 9.8, 3.28, 1.8);
for (e = [2, 3]) x_rake(blocks[0], e);
