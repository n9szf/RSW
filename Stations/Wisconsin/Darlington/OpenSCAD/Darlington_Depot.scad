// =====================================================================
//  MILWAUKEE ROAD - DARLINGTON, WIS. DEPOT (1889; J. T. W. Jennings)
//  Rib Side Works, 23 Dec 2026.  Drawn from photographs.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection 13 Aug 1942 and two of 16 Aug 1953; Wisconsin Historical Society property record HI63574. It stands, as the Depot Museum.
//  ESTIMATE: every size (by eye, about 76 x 24 ft), exact places of openings, town side, rooms, colours.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
//  Drawn as it was before 1956, when the freight part was cut off and moved.  A tape measure on the museum would settle the sizes.
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_STUC = "#BDBDB6"; DEPOT_BRACKETS = false; GABLE_OUT = 4; WAIN = 1.9;
L = 76; W = 24; C = 44.5;
blocks = [[0, L, 0, W, 12.8, 0.55, 1, 5, 0], [C - 5, 10, 14, 12.6, 10, 0.5, 5, 0, 1]];     // the second block is the square bay
wins  = concat([for (s = [0, 1], x = [64, 9.5]) [x, s, 2.8, 6.4, 3.4, 0]], [for (y = [6.5, 17.5]) [y, 3, 2.8, 6.4, 3.4, 0]], [for (k = [-2.1, 2.1]) [C + k, 1, 2.6, 5.4, 3.8, 1]], [[25.3, 2, 1.5, 5.4, 3.8, 1], [25.3, 3, 1.5, 5.4, 3.8, 1]]);
doors = [[54.5, 1, 3.4, 7, 0, 0], [36, 1, 3.2, 7, 0, 0], [28.5, 1, 6, 8, 2, 0], [12, 2, 7, 8.4, 2, 0], [54.5, 0, 3.4, 7, 0, 0], [24, 0, 7, 8, 2, 0]];
depot(blocks = blocks, wins = wins, doors = doors, chims = [[57, 12, 25]], plat = [-6, 90, 12, 0.5], main = 0, rooms = [[0, 32.5, 3], [32.5, 17, 1], [49.5, 26.5, 0]]);
paint("trim") for (x = [C - 5.1, C + 4.75]) fbox(x, 26.32, 0.5, 0.35, 0.35, 9.6);
// gable ends: boards and battens over a saw-tooth board
if (DEPOT_ROOF) for (e = [2, 3]) on_face(blocks[0], 12, e) { paint("walls") for (u = [-11.5 : 1.15 : 11.6]) translate([ft(u - 0.12), ft(11.2), 0]) cube([ft(0.24), ft(1.4 + 0.55 * (12 - abs(u)) - 0.2), ft(0.14)]);
    paint("trim") { translate([-ft(12), ft(11.1), 0]) cube([ft(24), ft(0.35), ft(0.22)]); for (u = [-11.6 : 0.8 : 11.5]) translate([ft(u), ft(11.15), 0]) linear_extrude(ft(0.18)) polygon([[-ft(0.4), 0], [ft(0.4), 0], [0, -ft(0.7)]]); } }
module board(e, z, w, name) if (DEPOT_ROOF) on_face(blocks[0], W / 2, e) { paint("trim") translate([-ft(w / 2), ft(z), 0]) cube([ft(w), ft(1.5), ft(0.25)]); paint("walls") translate([0, ft(z + 0.35), ft(0.24)]) linear_extrude(ft(0.1)) resize([ft(w - 1), ft(0.85)]) text(name, size = 10, halign = "center"); }
board(2, 14, 9, "DARLINGTON"); board(3, 14, 9, "DARLINGTON");
for (s = [0, 1], x = [2, 14, 22, 33, 50.6, 59, 68, 74]) g_brk(blocks[0], s, x, x, 1, 9.5, 4, 2.4);
