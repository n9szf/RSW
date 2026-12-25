// =====================================================================
//  MILWAUKEE ROAD - WAUKAU, WIS. DEPOT (standing in 1948)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 17 Dec 1948.
//  ESTIMATE: every size (by eye, about 44 x 28 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
DEPOT_LAP = false;       // this station draws its own boards (24 Dec 2026)
COL_BODY = "#DAD8D0"; COL_TRIM = "#6E6A60";
DEPOT_BRACKETS = false; GABLE_OUT = 3.4; WAIN = 2.1;
blocks = [[0, 44, 0, 28, 17, 0.5, 1, 4.6, 0]];
wins  = [[4.5, 3, 2.6, 4.6, 11.4, 0], [14, 3, 2.6, 4.6, 11.4, 0], [23, 3, 2.6, 4.6, 11.4, 0], [4.5, 3, 2.8, 5.2, 3.6, 0], [12, 1, 2.8, 6, 3.6, 0], [8, 0, 2.8, 6, 3.6, 0], [34, 0, 2.8, 6, 3.6, 0], [9, 2, 2.8, 6, 3.6, 0], [19, 2, 2.8, 6, 3.6, 0]];
doors = [[11, 3, 3.2, 7.2, 0, 0], [23, 3, 5, 7.8, 2, 0], [37, 1, 6.5, 7.8, 2, 0], [24, 1, 6.5, 7.8, 2, 0], [20, 0, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[30, 14, 27]], plat = [-6, 56, 9, 1], main = 0, rooms = [[0, 14, 0], [14, 10, 1], [24, 20, 3]]);
for (e = [2, 3]) x_rake(blocks[0], e);
x_batten(blocks, wins, doors, bays, 0.8, [0]);
x_floor2(blocks[0], 10.6);
// hoods over the end doors, point at the top of the gable
paint("trim") for (q = [[11, 4.6], [23, 6.6]]) hull() { fbox(43.9, q[0] - q[1] / 2, 10.2, 0.2, q[1], 0.3); fbox(45.6, q[0] - q[1] / 2, 9.2, 0.2, q[1], 0.3); }
if (DEPOT_ROOF) paint("trim") for (x = [47, -3.3]) translate([ft(x), ft(14), ft(23.4)]) cylinder(r1 = ft(0.35), r2 = ft(0.05), h = ft(2.2), $fn = 12);
on_face(blocks[0], 14, 3) { paint("trim") translate([-ft(3.6), ft(9.9) , 0]) cube([ft(7.2), ft(1.2), ft(0.3)]); paint("walls") translate([0, ft(10.15), ft(0.29)]) linear_extrude(ft(0.1)) resize([ft(6.2), ft(0.7)]) text("WAUKAU", size = 10, halign = "center"); }
for (s = [0, 1], x = [3, 16, 30.5, 42]) g_brk(blocks[0], s, x, x, 1, 14, 3.8, 2.6);
