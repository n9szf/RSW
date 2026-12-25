// =====================================================================
//  MILWAUKEE ROAD - DARIEN, WIS. DEPOT (standing in 1961)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 21 March 1961.
//  ESTIMATE: every size (by eye, about 62 x 26 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 4.5; WAIN = 2.1;
blocks = [[0, 62, 0, 26, 12.4, 0.5, 1, 5, 0], [33, 11, 15, 14, 9.5, 0.5, 5, 0, 1]];
wins  = [[20, 3, 2.8, 6, 3.6, 0], [56, 1, 2.8, 6, 3.6, 0], [22, 1, 2.8, 6, 3.6, 0], [6.4, 0, 2.8, 6, 3.6, 0], [50, 0, 2.8, 6, 3.6, 0], [36.085, 1, 2.7, 4.1, 3.8, 1], [40.915, 1, 2.7, 4.1, 3.8, 1], [27.65, 2, 1.7, 4.1, 3.8, 1], [27.65, 3, 1.7, 4.1, 3.8, 1]];
doors = [[48, 1, 3.2, 7.2, 0, 0], [29, 1, 3.2, 7.2, 0, 0], [12, 1, 6.5, 7.8, 2, 0], [12, 0, 6.5, 7.8, 2, 0], [8, 3, 7.5, 8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[46, 13, 24]], plat = [-8, 78, 12, 0.5], main = 0, rooms = [[0, 31, 3], [31, 15, 1], [46, 16, 0]]);
paint("trim") for (x = [32.9, 43.75]) fbox(x, 28.72, 0.5, 0.35, 0.35, 9);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 13.2, 7.5, "DARIEN");
for (s = [0, 1], x = [2, 10, 18, 26, 33, 45, 52, 60]) if (s == 0 || abs(x - 38.5) > 5.9) g_brk(blocks[0], s, x, x, 1, 9.3, 4.1, 2.25);
for (e = [2, 3]) x_rake(blocks[0], e);
