// =====================================================================
//  MILWAUKEE ROAD - ASTICO, WIS. DEPOT (standing in 1952)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 6 Sept 1952.
//  ESTIMATE: every size (by eye, about 40 x 20 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#DAD8D0"; COL_TRIM = "#6E6A60"; COL_STUC = "#DAD8D0";
DEPOT_BRACKETS = false; GABLE_OUT = 3.2; WAIN = 2.1;
blocks = [[0, 40, 0, 20, 12, 0.62, 1, 3.6, 0], [14.5, 11, 12, 11, 9.368, 0.5, 5, 0, 1]];
wins  = [[6, 1, 2.8, 6, 3.6, 0], [5, 2, 2.8, 6, 3.6, 0], [14, 2, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [17.585, 1, 2.7, 3.968, 3.8, 1], [22.415, 1, 2.7, 3.968, 3.8, 1], [21.65, 2, 1.7, 3.968, 3.8, 1], [21.65, 3, 1.7, 3.968, 3.8, 1]];
doors = [[11, 1, 3.2, 7.2, 0, 0], [33, 1, 6, 7.8, 2, 0], [33, 0, 6, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[17, 9, 24]], plat = [-8, 56, 12, 0.5], main = 0, rooms = [[0, 13.5, 0], [13.5, 11.5, 1], [25, 15, 3]]);
paint("trim") for (x = [14.4, 25.25]) fbox(x, 22.72, 0.5, 0.35, 0.35, 8.868);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 12.6, 7, "ASTICO");
for (e = [2, 3]) x_rake(blocks[0], e);
x_truss(blocks[0], 2); x_truss(blocks[0], 3);
translate([ft(20), ft(23), 0]) g_cross(7, 9.8, 15, 5.5, 0, 0, 11, 0, 1.6);     // cross gable over the bay
