// =====================================================================
//  MILWAUKEE ROAD - INGLESIDE, ILL. DEPOT (standing in 1947)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 20 July 1947 (track side from the left-hand end).
//  ESTIMATE: every size (by eye), the right-hand end, town side, rooms, colours (black and white photograph).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#7F7766"; COL_TRIM = "#C9C4B6"; COL_STONE = "#625A4B"; COL_STUC = "#7F7766"; DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[0, 60, 0, 24, 11.5, 0.45, 5, 4.4, 0]];
wins  = [[53, 1, 3, 6, 3.6, 0], [23, 1, 3, 6, 3.6, 0], [6, 3, 3, 6, 3.6, 0], [18, 3, 3, 6, 3.6, 0], [50, 0, 3, 6, 3.6, 0], [38, 0, 3, 6, 3.6, 0], [22, 0, 3, 6, 3.6, 0]];
doors = [[46.5, 1, 3.4, 7.4, 0, 0], [8, 1, 6.5, 8, 2, 0], [8, 0, 6.5, 8, 2, 0], [44, 0, 3.4, 7.4, 0, 0], [12, 3, 3.4, 7.4, 0, 0]];
bays  = [[34, 1, 14, 3, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-8, 100, 14, 0.5], main = 0, rooms = [[0, 15, 2], [15, 12, 5], [27, 14, 1], [41, 19, 0]]);
g_band(blocks, wins, doors, bays, 3.3, [0]);
// steep roof with a flare at the eave: gabled at the low-x end, hipped at the other.  P = [[distance from the ridge line, height], ...]
module hs(x0, x1, ym, P, t) intersection() { h = P[0][0];
    g_along(x0, x1, ym) polygon(g_ft(concat([[-h, 0]], [for (p = g_sym(P)) [p[0], p[1] + t]], [[h, 0]])));
    translate([0, ft(90), 0]) rotate([90, 0, 0]) linear_extrude(ft(180)) polygon(g_ft(concat([[x0 - 1, 0], [x1, 0]], [for (p = P) [x1 - h + p[0], p[1] + t]], [[x0 - 1, P[len(P) - 1][1] + t]]))); }
module hiproof(x0, x1, ym, P, t = 0.6) if (DEPOT_ROOF) { paint("roof") difference() { hs(x0, x1, ym, P, t); hs(x0 - 0.01, x1, ym, P, 0); fbox(x0 - 9, ym - 90, -1, x1 - x0 + 20, 180, P[0][1] + 1); }
    paint("trim") { for (s = [-1, 1]) fbox(x0, ym + s * P[0][0] - (s > 0 ? 0.4 : 0), P[0][1] - 0.5, x1 - x0, 0.4, 0.6); fbox(x1 - 0.4, ym - P[0][0], P[0][1] - 0.5, 0.4, 2 * P[0][0], 0.6); } }
P = [[11, 11.6], [0, 25.5]];
// long low roof over building and covered platform
if (DEPOT_ROOF) { paint("roof") difference() { roof_solid(-4.4, 88.8, -4.4, 32.8, 9.5, 0.45, 0); translate([0, 0, -ft(0.6)]) roof_solid(-4.4, 88.8, -4.4, 32.8, 9.5, 0.45, 0); fbox(0.05, 0.05, 0, 59.9, 23.9, 11.4); }
    paint("trim") difference() { fbox(-4.4, -4.4, 9, 88.8, 32.8, 0.5); fbox(0.1, 0.1, 0, 59.8, 23.8, 30); fbox(61, 1, 0, 18, 22, 30); } }
hiproof(15, 57, 12, P);
g_end(16, 12, 10.4, P, 11.6); g_barge(14.95, 12, P, 99, 0.9);
if (DEPOT_ROOF) paint("chimney") { fbox(57.6, 9.6, 12, 2.4, 4.8, 13); fbox(57.3, 9.3, 24.4, 3, 5.4, 0.6); }
// covered platform: beam, piers with paired columns
paint("platform") fbox(60, -3, 0, 24, 27.1, 0.5);
paint("trim") { for (y = [0.4, 22.6]) fbox(60, y, 8.6, 20, 1, 1.4); fbox(79, 0.4, 8.6, 1, 23.2, 1.4); for (y = [1.2, 22.8], q = [[-0.8, -0.8], [0.8, -0.8], [0.8, 0.8], [-0.8, 0.8]]) translate([ft(79 + q[0]), ft(y + q[1]), ft(3.6)]) cylinder(r = ft(0.42), h = ft(5.1), $fn = 16); }
paint("stone") for (y = [1.2, 22.8]) fbox(77.5, y - 1.5, 0, 3, 3, 3.4);
paint("trim") for (y = [1.2, 22.8]) fbox(77.3, y - 1.7, 3.3, 3.4, 3.4, 0.35);
// name board on the edge of the roof
if (DEPOT_ROOF) { paint("trim") fbox(81.6, 7, 11.1, 0.3, 10, 1.6); paint("walls") translate([ft(81.91), ft(12), ft(11.5)]) rotate([90, 0, 90]) linear_extrude(ft(0.1)) resize([ft(9), ft(0.85)]) text("INGLESIDE", size = 10, halign = "center"); }
