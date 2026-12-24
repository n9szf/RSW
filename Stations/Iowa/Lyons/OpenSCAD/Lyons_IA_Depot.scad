// =====================================================================
//  MILWAUKEE ROAD - LYONS, IOWA DEPOT (now part of Clinton; standing in 1956)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 3 Sept 1956.
//  ESTIMATE: every size (by eye, about 42 x 26 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#A39C8C"; COL_STONE = "#6A6252"; COL_TRIM = "#57503F";
DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[0, 42, 0, 26, 13, 0.62, 0, 5, 0]];
wins  = [[4, 3, 3, 6.4, 4.2, 0], [17, 3, 3, 6.4, 4.2, 0], [38, 1, 2.6, 6.4, 4.2, 0], [29.5, 1, 2.6, 6.4, 4.2, 0], [6, 1, 2.6, 6.4, 4.2, 0], [30, 0, 2.8, 6, 3.6, 0], [18, 0, 2.8, 6, 3.6, 0], [8, 2, 2.8, 6, 3.6, 0]];
doors = [[34, 1, 3.2, 7.2, 0, 0], [10.5, 1, 3.2, 7.2, 0, 0], [8, 0, 6.5, 8, 2, 0]];
bays  = [[20.5, 1, 10.5, 3, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[25, 9, 25.5]], plat = [-8, 58, 12, 0.5], main = 0, rooms = [[0, 15.5, 2], [15.5, 11.5, 1], [27, 15, 0]]);
g_band(blocks, wins, doors, bays, 3.5, [0]);
for (s = [0, 1], x = [2, 9.5, 13.5, 28, 32, 40]) if (s == 0 || abs(x - 20.5) > 5.65) g_brk(blocks[0], s, x, x, 1, 9.3, 4.1, 2.25);
for (y = [2, 24]) g_brk(blocks[0], 3, y, y, 1, 9.5, 4, 2.6); for (y = [2, 13, 24]) g_brk(blocks[0], 2, y, y, 1, 9.5, 4, 2.6);
on_face(blocks[0], 10.5, 3) { paint("trim") translate([-ft(3.2), ft(7.8), 0]) cube([ft(6.4), ft(1.3), ft(0.25)]); paint("walls") translate([0, ft(8.1), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(5.4), ft(0.75)]) text("LYONS", size = 10, halign = "center"); }
paint("platform") { fbox(4, -10, 0, 34, 9.9, 0.4); hull() { fbox(42, -11, 0, 10, 10, 2.6); fbox(60, -11, 0, 0.1, 10, 0.3); } }      // ramp on the town side
