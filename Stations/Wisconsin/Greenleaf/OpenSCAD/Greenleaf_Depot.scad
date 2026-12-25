// =====================================================================
//  MILWAUKEE ROAD - GREENLEAF, WIS. DEPOT (as in 1948; one end clipped by 1957)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 4 Sept 1948 and Aug 1957.
//  ESTIMATE: every size (by eye, about 46 x 22 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
COL_STUC = "#BDBDB6";
DEPOT_BRACKETS = false; GABLE_OUT = 3; WAIN = 2.1;
blocks = [[0, 46, 0, 22, 12.6, 0.6, 1, 3.4, 0], [27, 10, 13, 11.8, 10.16, 0.5, 5, 0, 1]];
wins  = [[26, 1, 2.8, 6, 3.6, 0], [41, 1, 2.8, 6, 3.6, 0], [40, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [29.815, 1, 2.7, 4.76, 3.8, 1], [34.185, 1, 2.7, 4.76, 3.8, 1], [23.55, 2, 1.7, 4.76, 3.8, 1], [23.55, 3, 1.7, 4.76, 3.8, 1]];
doors = [[10, 1, 6.5, 7.8, 2, 0], [20, 1, 3.2, 7.2, 0, 0], [10, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[28, 11, 23]], plat = [-8, 62, 12, 0.5], main = 0, rooms = [[0, 23, 3], [23, 12, 1], [35, 11, 0]]);
paint("trim") for (x = [26.9, 36.75]) fbox(x, 24.52, 0.5, 0.35, 0.35, 9.66);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 13, 8, "GREENLEAF");
for (s = [0, 1], x = [2, 16, 23, 40, 44]) if (s == 0 || abs(x - 32) > 5.4) g_brk(blocks[0], s, x, x, 1, 9.96, 2.788, 1.53);
for (e = [2, 3]) x_rake(blocks[0], e);
x_batten(blocks, wins, doors, bays, 0.8, [0]);
