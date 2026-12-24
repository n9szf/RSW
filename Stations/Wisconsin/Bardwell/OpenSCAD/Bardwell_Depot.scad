// =====================================================================
//  MILWAUKEE ROAD - BARDWELL, WIS. DEPOT (at the crossing; standing in 1961)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: seven of 26 March 1961: all four sides.
//  ESTIMATE: every size (by eye, about 28 x 17 ft), the sides that no photograph shows, rooms, colours (black and white photographs).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#DAD8D0"; COL_TRIM = "#6E6A60";
DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1; FLOOR = 2.6;
blocks = [[0, 28, 0, 17, 11.6, 0.42, 0, 3, 0]];
wins  = [[8, 1, 2.6, 3.6, 6, 0], [19, 1, 2.6, 3.6, 6, 0], [8.5, 2, 2.6, 3.6, 6, 0], [5, 3, 2.6, 3.6, 6, 0], [9, 0, 2.6, 3.6, 6, 0], [20, 0, 2.6, 3.6, 6, 0]];
doors = [[11, 3, 3.2, 7.2, 0, 0]];
bays  = [];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[14, 8.5, 17.5]], plat = [28, 40, -9, 0.4], main = 0, rooms = [[0, 14, 1], [14, 14, 0]]);
// steps and railing at the left-hand end
paint("foundation") { fbox(27.9, 8.6, 0, 4, 5, 2.5); for (i = [1 : 3]) fbox(31.8, 8.6, 0, i * 1.1, 5, 2.5 - i * 0.6); }
paint("trim") for (y = [8.7, 13.4]) { for (p = [[28.2, 5.6], [31.6, 5.6], [34.8, 3.4]]) fbox(p[0], y, 0, 0.2, 0.2, p[1]); hull() { fbox(28.2, y, 5.5, 0.2, 0.2, 0.2); fbox(31.6, y, 5.5, 0.2, 0.2, 0.2); } hull() { fbox(31.6, y, 5.5, 0.2, 0.2, 0.2); fbox(34.8, y, 3.3, 0.2, 0.2, 0.2); } }
// oil tank on the track side, small shed on the town side
paint("trim") { translate([ft(12), ft(19), ft(4.6)]) rotate([0, 90, 0]) cylinder(r = ft(1.7), h = ft(5), $fn = 28); for (x = [12.6, 16], y = [18, 19.8]) fbox(x, y, 0, 0.25, 0.25, 4); }
paint("walls") { fbox(18, -9, 0, 9, 7, 7); translate([ft(18), 0, 0]) rotate([90, 0, 90]) linear_extrude(ft(9)) polygon(g_ft([[-9, 7], [-2, 7], [-5.5, 9]])); }
paint("doors") fbox(26.9, -7, 0.3, 0.2, 3, 6.3);
paint("roof") g_along(17.3, 27.7, -5.5) g_shell([[4.3, 6.6], [0, 9.05]], 0.35);
// name board on the edge of the roof
if (DEPOT_ROOF) { paint("trim") fbox(29.9, 4, 11.2, 0.3, 9, 1.6); paint("walls") translate([ft(30.21), ft(8.5), ft(11.6)]) rotate([90, 0, 90]) linear_extrude(ft(0.1)) resize([ft(8), ft(0.85)]) text("BARDWELL", size = 10, halign = "center"); }
// name board on the edge of the roof
if (DEPOT_ROOF) { paint("trim") fbox(-2.2, 4, 11.2, 0.3, 9, 1.6); paint("walls") translate([ft(-2.21), ft(8.5), ft(11.6)]) rotate([90, 0, -90]) linear_extrude(ft(0.1)) resize([ft(8), ft(0.85)]) text("BARDWELL", size = 10, halign = "center"); }
