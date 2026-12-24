// =====================================================================
//  MILWAUKEE ROAD - ANDRES, ILL. DEPOT (standing in 1952)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: two of 15 March 1952: both ends.
//  ESTIMATE: every size (by eye, about 36 x 18 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#D3D0C6"; COL_STONE = "#7C776C"; COL_STUC = "#D3D0C6";
DEPOT_BRACKETS = false; GABLE_OUT = 3.2; WAIN = 2.1;
blocks = [[0, 36, 0, 18, 12.4, 0.68, 1, 3.6, 0], [13, 9.4, 11, 9.6, 9.552, 0.5, 5, 0, 1]];
wins  = [[5, 1, 2.8, 6, 3.6, 0], [4.8, 2, 3, 6.8, 3, 0], [13, 2, 3, 6.8, 3, 0], [9, 3, 3.4, 1.8, 12.2, 0], [8, 0, 2.8, 6, 3.6, 0], [20, 0, 2.8, 6, 3.6, 0], [15.653, 1, 2.7, 4.152, 3.8, 1], [19.747, 1, 2.7, 4.152, 3.8, 1], [19.45, 2, 1.6, 4.152, 3.8, 1], [19.45, 3, 1.6, 4.152, 3.8, 1]];
doors = [[10, 1, 3.2, 7.2, 0, 0], [29.5, 1, 6, 7.8, 2, 0], [29.5, 0, 6, 7.8, 2, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[13, 9, 23]], plat = [-8, 52, 12, 0.5], main = 0, rooms = [[0, 12.5, 0], [12.5, 10.75, 1], [23.25, 12.75, 3]]);
paint("trim") for (x = [12.9, 22.15]) fbox(x, 20.32, 0.5, 0.35, 0.35, 9.052);
module board(e, z, w, name, h = 1.4) if (DEPOT_ROOF) on_face(blocks[0], blocks[0][2] + blocks[0][3] / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(h), ft(0.25)]);
    paint("walls") translate([0, ft(z + h * 0.24), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(h * 0.55)]) text(name, size = 10, halign = "center"); }
board(2, 11.8, 6.5, "ANDRES");
for (s = [0, 1], x = [2, 8, 24.5, 34]) if (s == 0 || abs(x - 17.7) > 5.1) g_brk(blocks[0], s, x, x, 1, 9.352, 2.952, 1.62);
for (e = [2, 3]) x_rake(blocks[0], e);
// corner boards, belt lines and a short post in the gable
paint("trim") for (z = [2.7, 10.4]) difference() { fbox(-0.1, -0.1, z, 36.2, 18.2, 0.35); fbox(0.1, 0.1, 0, 35.8, 17.8, 30); for (d = doors) on_face(blocks[0], d[0], d[1]) translate([-ft(d[2] / 2), 0, -ft(1)]) cube([ft(d[2]), ft(9.6), ft(2)]); fbox(13, 17.5, 0, 9.4, 3, 30); }
if (DEPOT_ROOF) for (e = [2, 3]) on_face(blocks[0], 9, e) paint("trim") translate([-ft(0.35), ft(14.6), ft(2.6)]) cube([ft(0.7), ft(3.2), ft(0.5)]);
