// =====================================================================
//  MILWAUKEE ROAD - MARINETTE, WIS. DEPOT (1903; J. U. Nettenstrom)
//  Rib Side Works.  Redrawn from photographs 2026-12-23 (rev 2); the first shape is in Notes.
//  KNOWN (National Register 04001485): 24 x 112 ft over all, with a 24 x 24 ft porte-cochere at the north end; the 1903
//   plans say 112 x 28 (taken here as over the two bays); women's waiting room 23.6 ft, office 15 ft, men's room the same as
//   the women's; three chimneys.  The 1919 valuation sheet has a platform 88 ft long, the length of the closed part.
//  FROM PHOTOGRAPHS (1919 valuation photograph, MPL MilwRoad 7490, and after restoration): roofs, cross gables, bays, doors, windows, columns.
//  ESTIMATE: every height and roof slope, wing width 22 ft, exact place of openings.  COLOURS: as restored; the first colours are not known.
//  Data in feet: x along the track, low x = north (right-hand end seen from the track), y = 0 street side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BODY = "#8F8676"; COL_STONE = "#CDB56C"; COL_TRIM = "#645A4C"; COL_ROOF = "#55524E"; COL_DOOR = "#C2A95E"; COL_BRICK = "#B08D62"; COL_PLAT = "#8A5A4E"; COL_SASH = "#4C453B";
WAIN = 2.9; FLOOR = 1.2; C = 55.1; DEPOT_BRACKETS = false;
blocks = [[24, 62.2, 0, 24, 12.9, 0.45, 5, 4.2, 0], [86.2, 25.8, 1, 22, 12, 0.55, 5, 3.5, 0]];
wins  = concat([for (s = [0, 1], m = [34, 76.2], k = [-3.3, 0, 3.3]) [m + k, s, 2.7, 6, 4.4, 0]], [[7, 2, 2.7, 6, 4.4, 0], [17, 2, 2.7, 6, 4.4, 0], [12, 3, 5, 2.4, 7.2, 1]]);
doors = concat([for (s = [0, 1], k = [-9.4, 9.4]) [C + k, s, 3.2, 7, 0, 0]], [[99.5, 0, 5, 7.2, 1, 1], [99.5, 1, 5, 7.2, 1, 1]]);
bays  = [[C, 1, 11, 2.5, 0]];
RB = [[C, 0, 12.4, 1.5, 0]];     // square bay on the street side
depot(blocks = blocks, wins = wins, doors = doors, bays = bays, chims = [[27.6, 12, 30], [50, 12, 30], [82.6, 12, 30]],
      plat = [-8, 128, 14, 0.4], main = 0, rooms = [[0, 23.6, 4], [23.6, 15, 1], [38.6, 23.6, 0]]);
g_band(blocks, wins, doors, concat(bays, RB), 3.95, [0, 1]);
paint("stone") translate([ft(C), ft(24), ft(0.95)]) linear_extrude(ft(1.6)) difference() { polygon(g_ft([[-5.6, 0.05], [5.6, 0.05], [3.82, 2.57], [-3.82, 2.57]])); polygon(g_ft([[-5.3, 0], [5.3, 0], [3.6, 2.35], [-3.6, 2.35]])); }
// street bay with four small windows
paint("walls") fbox(C - 6.2, -1.5, 0.5, 12.4, 1.55, 10.3);
paint("stone") fbox(C - 6.27, -1.57, 0.55, 12.54, 1.5, 3.4);
paint("trim") { fbox(C - 6.36, -1.66, 3.9, 12.72, 1.6, 0.3); for (x = [C - 6.35, C + 5.95]) fbox(x, -1.65, 0.5, 0.4, 0.4, 10.3); }
for (k = [-4.6, -1.6, 1.6, 4.6]) translate([ft(C + k), -ft(1.5) - 0.01, 0]) rotate([90, 0, 0]) window(1.5, 2.6, 7);
// roofs
P = [[16.3, 11], [11.5, 13.6], [9, 16], [0, 26.6]]; Q = [[15, 11], [0, 19.4]];
module tie(x, z, hw) if (DEPOT_ROOF) paint("trim") fbox(x, 12 - hw, z, 0.4, 2 * hw, 0.7);
g_roof(22, 88.2, 12, P);
for (x = [24, 85.6]) g_end(x, 12, 12, P, 12.8);
for (x = [22.02, 87.83]) g_barge(x, 12, P, 99, 1.1);
tie(23.7, 21, 4.6); tie(86.1, 21, 4.6);
if (DEPOT_ROOF) { paint("roof") { g_along(-2.2, 24, 12) g_shell(Q); g_along(86.2, 114.4, 12) g_shell(Q); }
    paint("trim") for (r = [[-2.2, 26.2], [86.2, 28.2]], y = [-3, 26.6]) fbox(r[0], y, 10.65, r[1], 0.4, 0.55); }
g_barge(-2.18, 12, Q, 99, 1.1); g_barge(114.03, 12, Q, 99, 1.1);
g_end(111.4, 12, 11, Q, 11.9); g_end(0, 12, 11.4, Q, 11.6);
tie(-0.3, 11.2, 11.6); tie(111.9, 11.6, 11.4);
if (DEPOT_ROOF) { paint("trim") for (x = [-0.45, 112.1]) fbox(x, 5.5, 13, 0.35, 13, 1.4);                 // name boards
    paint("walls") for (x = [-0.12, 111.95], y = [2.5 : 3.8 : 22]) fbox(x, y - 0.2, 12, 0.18, 0.4, g_z(Q, abs(y - 12)) - 12.2);
    paint("trim") { for (x = [89.2 : 6 : 111], s = [0, 1]) translate([ft(x), ft(s ? 23 : 1), ft(9.6)]) rotate([0, 0, s ? 0 : 180]) bracket(3, 1.2);
        for (x = [27, 41, 69, 83], s = [0, 1]) translate([ft(x), ft(s ? 24 : 0), ft(9.6)]) rotate([0, 0, s ? 0 : 180]) bracket(3.4, 1.2); } }
// cross gables over the office
for (s = [0, 1]) g_at(C, s ? 25 : -1, s) { g_cross(7.2, 14.4, 25.2, 7, 14, 14, 13, 0, 1.6); if (DEPOT_ROOF) { paint("trim") rotate([0, 0, 90]) g_along(-0.05, 0.2, 0) translate([-ft(3), ft(19.6)]) square([ft(6), ft(0.4)]);
    paint("walls") for (k = [-4 : 2 : 4]) fbox(k - 0.15, 0, 14.6, 0.3, 0.12, 10 - 1.5 * abs(k)); } }
// vertical strips that divide the clapboards
paint("walls") { for (x = [28.6, 40.6, 69.6, 82.8], y = [-0.12, 24]) fbox(x - 0.2, y, 4.3, 0.4, 0.12, 6.6); for (x = [90, 94, 105, 109], y = [0.88, 23]) fbox(x - 0.2, y, 4.3, 0.4, 0.12, 6.6); for (y = [5, 9, 15, 19]) fbox(111.95, y - 0.2, 4.3, 0.17, 0.4, abs(y - 12) < 4 ? 2.2 : 7.2); }
// porte-cochere: groups of three tapered columns on clapboard piers at the outside corners, single ones at the building
module col(x, y, z) paint("doors") translate([ft(x), ft(y), ft(z)]) { cylinder(r1 = ft(0.5), r2 = ft(0.36), h = ft(10.9 - z), $fn = 16); translate([0, 0, ft(10.5 - z)]) cylinder(r = ft(0.6), h = ft(0.45), $fn = 16); }
module pier(x, y, l, w) { paint("stone") fbox(x, y, 0.4, l, w, 3.7); paint("trim") { fbox(x - 0.15, y - 0.15, 4.05, l + 0.3, w + 0.3, 0.3); fbox(x - 0.1, y - 0.1, 0, l + 0.2, w + 0.2, 0.6); } }
for (y = [0.4, 20.6]) { pier(0.4, y, 3, 3); for (p = [[1.1, 0.7], [1.1, 2.3], [2.7, y < 9 ? 0.7 : 2.3]]) col(p[0], y + p[1], 4.3); }
for (y = [0.4, 21.8]) { pier(22, y, 1.8, 1.8); col(22.9, y + 0.9, 4.3); }
paint("trim") { for (y = [0.6, 22.6]) fbox(0.6, y, 10.9, 23.3, 0.8, 0.9); fbox(0.6, 0.6, 10.9, 0.8, 22.8, 0.9); }
if (DEPOT_ROOF) paint("walls") fbox(1, 1, 11.4, 22.8, 22, 0.3);
paint("platform") fbox(-4, -6, 0, 28, 30.2, 0.4);
paint("platform") fbox(86.2, 22.95, 0, 33.8, 1.1, 0.4);
