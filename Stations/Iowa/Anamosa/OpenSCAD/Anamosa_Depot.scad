// =====================================================================
//  MILWAUKEE ROAD - ANAMOSA, IOWA PASSENGER DEPOT (standing by 1913)
//  Rib Side Works, 23 Dec 2026.  First model.
//  EVIDENCE: Lake States Railway Historical Association, F.R. Ritzman Collection: 12 Oct 1947; two real-photo postcards, one used in 1913 (seen on eBay).
//  ESTIMATE: every size (by eye), the right-hand end, town side, rooms, wall materials (drawn as brick on a stone foot) and colours.
//  Data in feet: x along the track, low x = right-hand end seen from the track, y = 0 town side, track side +y.
//  SCALE 29 G, 48 O, 87 HO.  Not cut into print sections.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
include <../../../_common/depot_extras.scad>
include <../../../_common/depot_gables.scad>
COL_BRICK = "#9C6B4C"; COL_STONE = "#B9AC92"; COL_TRIM = "#4E4434"; COL_ROOF = "#5A5450"; COL_BODY = "#8C7A5E"; COL_PLAT = "#8A5A4E"; DEPOT_BRACKETS = false;
FLOOR = 1; M = 40; ME = 88;      // main part from x = M to ME; the wing is 0 to M
blocks = [[M, ME - M, 0, 30, 12.6, 0.9, 5, 3, 2], [0, M + 0.7, 4, 22, 10.6, 0.4, 5, 3, 2]];
wins  = [[81, 1, 3, 6, 4, 0], [76.5, 1, 3, 6, 4, 0], [46, 1, 3, 6, 4, 0], [58.5, 1, 3.2, 6, 4, 0], [66.5, 1, 3.2, 6, 4, 0], [62.5, 1, 3.2, 6, 4, 0], [80, 0, 3, 6, 4, 0], [70, 0, 3, 6, 4, 0], [50, 0, 3, 6, 4, 0], [26, 1, 2.8, 4.6, 4.6, 1], [26, 0, 2.8, 4.6, 4.6, 1]];
doors = [[71.5, 1, 3.6, 7.6, 0, 0], [52.5, 1, 3.6, 7.6, 0, 0], [60, 0, 3.6, 7.6, 0, 0], [12, 1, 7, 7.8, 1, 1], [12, 0, 7, 7.8, 1, 1]];
bays = [];
depot(blocks = blocks, wins = wins, doors = doors, chims = [], plat = [-14, 118, 14, 0.5], main = 0, rooms = [[0, 15, 2], [15, 12, 1], [27, 21, 0]]);
paint("platform") fbox(0, 25.9, 0, 40, 4.2, 0.5);
// stone foot
paint("stone") for (B = blocks) difference() { fbox(B[0] - 0.15, B[2] - 0.15, 0.2, B[1] + 0.3, B[3] + 0.3, 3); fbox(M + 0.1, 0.1, 0, ME - M - 0.2, 29.8, 9); fbox(0.1, 4.1, 0, M, 21.8, 9); for (d = doors) on_face(blocks[d[5]], d[0], d[1]) translate([-ft(d[2] / 2 + 0.35), 0, -ft(1)]) cube([ft(d[2] + 0.7), ft(9), ft(2)]); }
// roofs
P = [[19.5, 9.4], [0, 27]];
g_roof(M - 1, ME + 5, 15, P);
g_end(M, 15, 15, P, 12.5, 99, 2); g_end(ME - 0.6, 15, 15, P, 12.5, 99, 0);
g_barge(ME + 4.6, 15, P, 99, 1.3, 0.4); g_barge(M - 0.98, 15, P, 99, 1);
// open truss: arched brace, tie beams at the feet and short posts
module truss(x, h) if (DEPOT_ROOF) paint("trim") g_along(x, x + 0.45, 15) { difference() { intersection() { polygon(g_ft([[-h, 9.4], [h, 9.4], [0, 27 - (19.5 - h) * 0.9]])); translate([0, ft(8)]) scale([1, 1.12]) circle(r = ft(h * 0.75 + 0.9), $fn = 60); } translate([0, ft(8)]) scale([1, 1.12]) circle(r = ft(h * 0.75), $fn = 60); }
    for (k = [-1, 1]) { translate([k > 0 ? ft(h - 6.4) : -ft(h), ft(9.4)]) square([ft(6.4), ft(0.8)]); translate([ft(k * (h - 5.6) - 0.35), ft(9.4)]) square([ft(0.7), ft(3.9)]); } }
truss(ME + 4.5, 19.5);
// cross gable on the track side
CX = 62.5;
if (DEPOT_ROOF) { paint("roof") translate([ft(CX), 0, 0]) rotate([90, 0, 0]) translate([0, 0, -ft(36)]) linear_extrude(ft(21)) g_shell([[15, 9.6], [0, 23.2]]);
    paint("walls") translate([ft(CX), ft(30), 0]) rotate([90, 0, 0]) linear_extrude(ft(0.6)) polygon(g_ft([[-12, 12.3], [12, 12.3], [0, 23.1]]));
    paint("trim") { translate([ft(CX), ft(36.02), 0]) rotate([90, 0, 0]) linear_extrude(ft(0.4)) polygon(g_ft([[-15, 9.7], [0, 23.3], [15, 9.7], [15, 8.4], [0, 22], [-15, 8.4]]));
        for (k = [-1, 1]) { fbox(CX + k * 11.4 - (k > 0 ? 0 : 0.8), 30, 9.6, 0.8, 5.9, 0.8); translate([ft(CX + k * 11.8), ft(30), ft(4.6)]) scale([2, 1, 1]) bracket(5, 5); fbox(CX + k * 14.2 - 3.4, 35.6, 9.4, 3.4 + 3.4 * (k < 0 ? 1 : 0), 0.4, 0.7); }
        fbox(CX - 12, 30, 11.9, 24, 0.25, 0.5); } 
    translate([ft(CX), ft(30.01), 0]) rotate([90, 0, 180]) for (k = [-2, 2]) translate([ft(k), 0, 0]) window(2.6, 3.4, 14); }
// waiting-room bay: half an octagon at the left-hand end, with a pointed roof
module oct(r) intersection() { rotate(22.5) circle(r = r, $fn = 8); translate([-ft(0.7), -ft(20)]) square([ft(40), ft(40)]); }
translate([ft(ME), ft(15), 0]) { paint("brick") linear_extrude(ft(10)) oct(ft(8.6)); paint("stone") { translate([0, 0, ft(0.2)]) linear_extrude(ft(3)) oct(ft(8.75)); translate([0, 0, ft(4.3)]) linear_extrude(ft(0.4)) oct(ft(8.8)); }
    paint("trim") translate([0, 0, ft(9.7)]) linear_extrude(ft(0.6)) oct(ft(10.6));
    if (DEPOT_ROOF) paint("roof") intersection() { translate([0, 0, ft(10.2)]) rotate(22.5) cylinder(r1 = ft(10.8), r2 = ft(0.2), h = ft(7), $fn = 8); translate([0, -ft(20), 0]) cube([ft(40), ft(40), ft(40)]); }
    for (a = [-45, 0, 45]) rotate(a) translate([ft(8.6 * cos(22.5)) + 0.01, 0, 0]) rotate([90, 0, 90]) window(2.8, 2.6, 6.4);
    if (DEPOT_ROOF) { paint("trim") translate([ft(8.8), -ft(4), ft(10.6)]) cube([ft(0.3), ft(8), ft(1.5)]); paint("walls") translate([ft(9.1), 0, ft(10.95)]) rotate([90, 0, 90]) linear_extrude(ft(0.1)) resize([ft(7), ft(0.8)]) text("ANAMOSA", size = 10, halign = "center"); } }
if (DEPOT_ROOF) paint("chimney") { fbox(80, 12.4, 25, 2.8, 5.2, 6.2); fbox(79.8, 12.2, 30.6, 3.2, 5.6, 0.5); }
// low wing
if (DEPOT_ROOF) { paint("roof") difference() { roof_solid(-4, 90, -1, 32, 9, 0.4, 0); translate([0, 0, -ft(0.6)]) roof_solid(-4, 90, -1, 32, 9, 0.4, 0); fbox(M - 0.1, -9, 0, 90, 60, 60); fbox(0.7, 4.7, 0, 39, 20.6, 10.4); } paint("trim") difference() { fbox(-4, -1, 8.6, 44, 32, 0.5); fbox(-0.1, 3.9, 0, 41, 22.2, 30); } }
for (s = [0, 1], x = [3, 18, 32]) g_brk(blocks[1], s, x, x, 1, 8.7, 4, 2);
for (s = [0, 1], x = s ? [44, 49, 84] : [44, 55, 66, 77, 85]) g_brk(blocks[0], s, x, x, 1, 9.6, 3.6, 2.2);
