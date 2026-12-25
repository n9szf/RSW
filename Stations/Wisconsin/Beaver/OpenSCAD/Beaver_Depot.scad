// =====================================================================
//  MILWAUKEE ROAD - BEAVER, WIS. DEPOT (standing in 1948)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 4 Sept 1948.
//  ESTIMATE: every size (by eye, about 46 x 24 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
COL_BODY = "#DAD8D0"; COL_TRIM = "#6E6A60"; COL_STUC = "#DAD8D0";
DEPOT_BRACKETS = false; GABLE_OUT = 2.2; WAIN = 2.1;
blocks = [[0, 46, 0, 24, 12.2, 0.52, 1, 2.6, 0], [20.5, 11, 14, 12.6, 10.448, 0.5, 5, 0, 1]];
wins  = [[41, 1, 2.8, 6, 3.6, 0], [6, 3, 2.8, 6, 3.6, 0], [17, 3, 2.8, 6, 3.6, 0], [38, 0, 2.8, 6, 3.6, 0], [16, 0, 2.8, 6, 3.6, 0], [23.585, 1, 2.7, 5.048, 3.8, 1], [28.415, 1, 2.7, 5.048, 3.8, 1], [25.45, 2, 1.6, 5.048, 3.8, 1], [25.45, 3, 1.6, 5.048, 3.8, 1]];
doors = [[35, 1, 3.2, 7.2, 0, 0], [9, 1, 6.5, 7.8, 2, 0], [9, 0, 6.5, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[25, 12, 22.5]], plat = [-8, 62, 12, 0.5], main = 0, rooms = [[0, 16.75, 3], [16.75, 14.25, 1], [31, 15, 0]]);
paint("trim") for (x = [20.4, 31.25]) fbox(x, 26.32, 0.5, 0.35, 0.35, 9.948);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(3, 12.6, 7, "BEAVER");
x_batten(blocks, wins, doors, bays, 0.8, [0]);
