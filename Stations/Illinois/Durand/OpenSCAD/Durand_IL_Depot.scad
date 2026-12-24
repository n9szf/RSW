// =====================================================================
//  MILWAUKEE ROAD - DURAND, ILL. DEPOT (as in 1957; roof altered by 1964)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: undated, 11 July 1957, 26 Oct 1964, four of 22 Sept 1967.
//  ESTIMATE: every size (by eye, about 56 x 24 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; COL_STUC = "#D3D0C6";
DEPOT_BRACKETS = false; GABLE_OUT = 4; WAIN = 2.1;
blocks = [[0, 56, 0, 24, 12.4, 0.5, 1, 5, 0], [17, 11, 14, 13, 9.5, 0.5, 5, 0, 1]];
wins  = [[5, 1, 2.8, 6, 3.6, 0], [5, 0, 2.8, 6, 3.6, 0], [15, 0, 2.8, 6, 3.6, 0], [7, 2, 2.8, 6, 3.6, 0], [17, 2, 2.8, 6, 3.6, 0], [17.5, 3, 2.8, 6, 3.6, 0], [20.085, 1, 2.7, 4.1, 3.8, 1], [24.915, 1, 2.7, 4.1, 3.8, 1], [25.65, 2, 1.7, 4.1, 3.8, 1], [25.65, 3, 1.7, 4.1, 3.8, 1]];
doors = [[11.5, 1, 3.2, 7.2, 0, 0], [32, 1, 3.2, 7.2, 0, 0], [45, 1, 6.5, 7.8, 2, 0], [45, 0, 6.5, 7.8, 2, 0], [8, 3, 7, 8.2, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[14, 12, 24]], plat = [-8, 72, 12, 0.5], main = 0, rooms = [[0, 16.5, 0], [16.5, 12, 1], [28.5, 27.5, 3]]);
paint("trim") for (x = [16.9, 27.75]) fbox(x, 26.72, 0.5, 0.35, 0.35, 9);
g_band(blocks, wins, doors, bays, 3, [0, 1]);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 13.2, 8, "DURAND");
board(3, 13.2, 8, "DURAND");
for (s = [0, 1], x = [2, 8, 14, 30, 36, 41, 50, 54]) if (s == 0 || abs(x - 22.5) > 5.9) g_brk(blocks[0], s, x, x, 1, 9.3, 4.1, 2.25);
for (e = [2, 3]) x_rake(blocks[0], e);
paint("platform") fbox(56, -4, 0, 9, 30, 2.6);     // loading platform at the freight end
