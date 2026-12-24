// =====================================================================
//  MILWAUKEE ROAD - SOUTH BELOIT, ILL. DEPOT, lettered WEST YARD (standing in 1964)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 26 Oct 1964 (track side).
//  ESTIMATE: every size (by eye), town side, rooms, colours (black and white photograph).
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#C2BCAE"; COL_TRIM = "#5B5445"; COL_STONE = "#8A8272"; DEPOT_BRACKETS = false; GABLE_OUT = 0; WAIN = 2.1;
blocks = [[30, 42, 0, 24, 11.3, 0.5, 5, 4, 0], [0, 30.5, 2, 20, 11, 0.42, 5, 3.5, 0]];
wins  = [[43, 1, 2.8, 6, 3.6, 0], [49, 1, 2.8, 6, 3.6, 0], [62.5, 1, 2.8, 6, 3.6, 0], [8, 3, 2.8, 6, 3.6, 0], [16, 3, 2.8, 6, 3.6, 0], [40, 0, 2.8, 6, 3.6, 0], [62, 0, 2.8, 6, 3.6, 0], [6.5, 1, 3, 6, 3.6, 1], [15, 1, 3, 6, 3.6, 1], [23, 1, 3, 6, 3.6, 1], [7, 2, 2.6, 5, 4.6, 1], [17, 2, 2.6, 5, 4.6, 1], [15, 0, 2.8, 6, 3.6, 1]];
doors = [[34.5, 1, 3.4, 7.4, 0, 0], [67.5, 1, 3.4, 7.4, 0, 0], [52, 0, 3.4, 7.4, 0, 0]];
bays  = [[56, 1, 6.5, 1.6, 0]];
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [], plat = [-6, 86, 14, 0.4], main = 0, rooms = [[0, 21, 0], [21, 10, 1], [31, 11, 4]]);
g_band(blocks, wins, doors, bays, 3.2, [0, 1]);
// steep roof with a flare at the eave: gabled at the low-x end, hipped at the other.  P = [[distance from the ridge line, height], ...]
module hs(x0, x1, ym, P, t) intersection() { h = P[0][0];
    g_along(x0, x1, ym) polygon(g_ft(concat([[-h, 0]], [for (p = g_sym(P)) [p[0], p[1] + t]], [[h, 0]])));
    translate([0, ft(90), 0]) rotate([90, 0, 0]) linear_extrude(ft(180)) polygon(g_ft(concat([[x0 - 1, 0], [x1, 0]], [for (p = P) [x1 - h + p[0], p[1] + t]], [[x0 - 1, P[len(P) - 1][1] + t]]))); }
module hiproof(x0, x1, ym, P, t = 0.6) if (DEPOT_ROOF) { paint("roof") difference() { hs(x0, x1, ym, P, t); hs(x0 - 0.01, x1, ym, P, 0); fbox(x0 - 9, ym - 90, -1, x1 - x0 + 20, 180, P[0][1] + 1); }
    paint("trim") { for (s = [-1, 1]) fbox(x0, ym + s * P[0][0] - (s > 0 ? 0.4 : 0), P[0][1] - 0.5, x1 - x0, 0.4, 0.6); fbox(x1 - 0.4, ym - P[0][0], P[0][1] - 0.5, 0.4, 2 * P[0][0], 0.6); } }
P = [[16, 9.3], [10.5, 12.2], [0, 23.2]];
hiproof(28.6, 76, 12, P);
g_end(30, 12, 12, P, 11.2); g_barge(28.55, 12, P, 99, 0.9);
// wing
if (DEPOT_ROOF) { paint("roof") difference() { roof_solid(-3.5, 60, -1.5, 27, 9.5, 0.42, 0); translate([0, 0, -ft(0.6)]) roof_solid(-3.5, 60, -1.5, 27, 9.5, 0.42, 0); fbox(30.3, -9, 0, 90, 60, 60); fbox(0.05, 2.05, 0, 32, 19.9, 10.9); }
    paint("trim") difference() { fbox(-3.5, -1.5, 9, 33.5, 27, 0.55); fbox(0.1, 2.1, 0, 60, 19.8, 30); } }
for (s = [0, 1], x = [32, 46, 52.5, 60, 70.5]) g_brk(blocks[0], s, x, x, 1, 9, 3.6, 3);
paint("platform") fbox(-6, 22, 0, 36, 2.05, 0.4);
// awning over the ticket window, name on the roof
paint("sash") hull() { fbox(52.4, 25.5, 8.6, 7.2, 0.2, 0.2); fbox(52.4, 28.4, 6.6, 7.2, 0.2, 0.2); }
if (DEPOT_ROOF) { paint("trim") fbox(51.5, 27.6, 10, 9, 0.3, 1.5); paint("walls") translate([ft(56), ft(27.91), ft(10.35)]) rotate([90, 0, 180]) linear_extrude(ft(0.1)) resize([ft(8), ft(0.8)]) text("WEST YARD", size = 10, halign = "center"); }
