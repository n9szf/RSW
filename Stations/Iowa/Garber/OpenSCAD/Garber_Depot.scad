// =====================================================================
//  MILWAUKEE ROAD - GARBER, IOWA DEPOT (retired, a house in 1959)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: two of 17 Sept 1959.
//  ESTIMATE: every size (by eye), town side, rooms, colours (black and white photographs). The outside chimney may have come with the change to a house.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#DAD8D0"; COL_TRIM = "#6E6A60"; DEPOT_BRACKETS = false; GABLE_OUT = 2.6; WAIN = 2.1;
blocks = [[0, 28, 0, 22, 19, 0.5, 5, 2.6, 0], [27.5, 27, 0, 22, 11.8, 0.5, 5, 3.6, 0]];
wins  = [[5, 1, 2.8, 5, 12.4, 0], [14, 1, 2.8, 5, 12.4, 0], [23, 1, 2.8, 5, 12.4, 0], [5, 1, 2.8, 5.6, 3.6, 0], [11, 1, 2.8, 5.6, 3.6, 0], [23.5, 1, 2.8, 5.6, 3.6, 0], [6, 2, 2.8, 5, 12.4, 0], [17, 2, 2.8, 5, 12.4, 0], [6, 2, 2.8, 5.6, 3.6, 0], [17, 2, 2.8, 5.6, 3.6, 0], [6, 0, 2.8, 5, 12.4, 0], [20, 0, 2.8, 5, 12.4, 0], [6, 0, 2.8, 5.6, 3.6, 0], [20, 0, 2.8, 5.6, 3.6, 0]];
doors = [[17.6, 1, 3.4, 7.2, 0, 0], [13, 0, 3.4, 7.2, 0, 0], [39, 1, 7, 8, 2, 1], [39, 0, 7, 8, 2, 1], [11, 3, 7, 8, 2, 1]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-6, 66, 10, 0.5], main = 0, rooms = [[0, 15, 0], [15, 13, 1]]);
x_floor2(blocks[0], 11);
x_roof(blocks[0], 1, 2.6, 2, [blocks[1]]);
x_roof(blocks[1], 1, 0, 2.6, [blocks[0]], false, true);
paint("chimney") { fbox(-1.3, 10.6, 0, 1.3, 2.6, 18.6); fbox(-2.2 + 0.9, 10.6, 18.5, 1.4, 2.6, 8.5); fbox(-1.5, 10.4, 26.6, 1.8, 3, 0.5); }
for (s = [0, 1], x = [31, 46, 53]) g_brk(blocks[1], s, x, x, 1, 9.4, 3, 2);
on_face(blocks[1], 11, 3) { paint("trim") translate([-ft(3.4), ft(11.4), 0]) cube([ft(6.8), ft(1.3), ft(0.25)]); if (DEPOT_ROOF) paint("walls") translate([0, ft(11.7), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(5.8), ft(0.75)]) text("GARBER", size = 10, halign = "center"); }
